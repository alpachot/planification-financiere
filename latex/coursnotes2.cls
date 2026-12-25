% File: coursnotes2.cls
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{coursnotes2}[2026/05/02 v2 Notes de cours]

\LoadClass[10pt, twocolumn, twoside]{article}

% ---------------------------------------------------------------
% Encodage et langue
% ---------------------------------------------------------------
\RequirePackage{fontspec}
\RequirePackage[french]{babel}

% ---------------------------------------------------------------
% Police
% ---------------------------------------------------------------
\setmainfont{Erewhon}[
	Scale = 0.92,
    Extension      = .otf,
    UprightFont    = *-Regular,
    BoldFont       = *-Bold,
    ItalicFont     = *-Italic,
    BoldItalicFont = *-BoldItalic,
    SmallCapsFont  = *-Regular,
    SmallCapsFeatures = {Letters=SmallCaps}
]

% ---------------------------------------------------------------
% Mathématiques
% ---------------------------------------------------------------
\RequirePackage{amsmath}
\RequirePackage{amssymb}

% ---------------------------------------------------------------
% Tableaux
% ---------------------------------------------------------------
%\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{ragged2e} % Pour la commande \justifying
%\keepXColumns          % conserve le comportement des colonnes X
\RequirePackage{booktabs}% \toprule, \midrule, \bottomrule
%\RequirePackage{multirow}% \multirow
%\RequirePackage{makecell}% \makecell[alignement]{contenu}

% ---------------------------------------------------------------
% Mise en page
% ---------------------------------------------------------------
\RequirePackage[letterpaper, margin=0.2in, includeheadfoot]{geometry}
%\geometry{showframe}
%\setlength{\headsep}{6pt}
\newlength{\headsepreduction}
\setlength{\headsepreduction}{10pt}
\addtolength{\headsep}{-\headsepreduction}
\addtolength{\textheight}{\headsepreduction}
\RequirePackage{setspace}% \onehalfspacing \doublespacing \setstretch{1.05}
%\RequirePackage{layout}%\layout

% ---------------------------------------------------------------
% Micro-typographie
% ---------------------------------------------------------------
\RequirePackage{microtype}

% ---------------------------------------------------------------
% Titres de sections
% ---------------------------------------------------------------
\RequirePackage{titlesec}
% {before}{after}{indent}
\titlespacing*{\section}{0pt}{6pt}{2pt}
\titlespacing*{\subsection}{0pt}{4pt}{1pt}
\titlespacing*{\subsubsection}{0pt}{3pt}{1pt}

% ---------------------------------------------------------------
% Colonnes
% ---------------------------------------------------------------
\RequirePackage{multicol}% disponible pour usage ponctuel si besoin

% ---------------------------------------------------------------
% Espacement entre paragraphes
% ---------------------------------------------------------------
\RequirePackage{parskip}
\setlength{\parskip}{2pt}

% ---------------------------------------------------------------
% Listes
% ---------------------------------------------------------------
\RequirePackage{enumitem}
\setlist{noitemsep, topsep=0pt, partopsep=0pt}
\setlist[itemize,1]{label=\textbullet}
\setlist[itemize,2]{label=\textbullet}
\setlist[itemize,3]{label=\textbullet}

% ---------------------------------------------------------------
% Outils divers
% ---------------------------------------------------------------
\RequirePackage{caption}
%\RequirePackage{lipsum}

% ---------------------------------------------------------------
% Couleurs
% ---------------------------------------------------------------
\RequirePackage[dvipsnames,table]{xcolor}
\definecolor{DeepNavy}{RGB}{30,35,80}
\definecolor{IdxEcran}{RGB}{20,70,160}% bleu foncé, lisible à l'écran

% ---------------------------------------------------------------
% Commande \idx{texte}{entrée index}
% Affiche le texte en couleur ET génère l'entrée d'index
% Pour les sous-entrées : \idx{texte}{entrée!sous-entrée}
% Pour les see : \idxsee{entrée}{renvoi} (sans coloration)
%
% La couleur dépend du mode d'impression (voir ci-dessous) :
%   écran  → IdxEcran  (bleu clair, défaut)
%   papier → DeepNavy  (quasi-noir, contraste N&B)
% ---------------------------------------------------------------
\RequirePackage{etoolbox}

% Booléen : true = écran (défaut), false = papier
\newbool{modeecran}
\setbool{modeecran}{true}% écran par défaut

\newcommand{\ImpressionEcran}{\setbool{modeecran}{true}}
\newcommand{\ImpressionPapier}{\setbool{modeecran}{false}}

\newcommand{\idx}[2]{%
  \ifbool{modeecran}%
    {\textcolor{IdxEcran}{\textbf{#1}}}%
    {\textcolor{DeepNavy}{\textbf{#1}}}%
  \index{#2}%
}
\newcommand{\idxsee}[2]{\index{#1|see{#2}}}

% ---------------------------------------------------------------
% Mise en avant "important pour l'examen"
% Usage :
%   - mot/titre inline : \examen{texte}
%   - bloc de texte    : \begin{examenbloc} ... \end{examenbloc}
%
% Interrupteur dans le document principal :
%   \ExamenModeOn   → mise en avant visible
%   \ExamenModeOff  → \examen{} transparent, examenbloc sans fond (défaut)
% ---------------------------------------------------------------
\RequirePackage[skins,breakable]{tcolorbox}

\definecolor{SableExamen}{RGB}{254,240,225}
\definecolor{JauneExamen}{RGB}{230,184,0}
\definecolor{JauneExamenTexte}{RGB}{140,95,0}

% Booléen interne
\newbool{examenmode}
\setbool{examenmode}{false}% OFF par défaut

% Commandes publiques à placer dans le document principal
\newcommand{\ExamenModeOn}{\setbool{examenmode}{true}}
\newcommand{\ExamenModeOff}{\setbool{examenmode}{false}}

% \examen{texte} : gras + couleur si ON, texte normal si OFF
\newcommand{\examen}[1]{%
  \ifbool{examenmode}%
    {\textbf{\textcolor{JauneExamenTexte}{#1}}}%
    {#1}%
}

% examenbloc : fond sable + encadré si ON, aucune mise en forme si OFF
% À utiliser dans le texte courant (peut se couper entre pages).
% \begin{examenbloc}
% \end{examenbloc}
\newenvironment{examenbloc}{%
  \ifbool{examenmode}%
    {\begin{tcolorbox}[
        colback=SableExamen,
        colframe=JauneExamen,
        boxrule=1pt,
        arc=2pt,
        breakable,
        left=6pt, right=6pt, top=4pt, bottom=4pt
      ]}%
    {}% OFF : rien
}{%
  \ifbool{examenmode}%
    {\end{tcolorbox}}%
    {}% OFF : rien
}

% examentab : même rendu qu'examenbloc mais SANS breakable.
% À utiliser OBLIGATOIREMENT à l'intérieur des flottants (table, table*,
% figure…). L'option breakable de tcolorbox entre en conflit avec les
% flottants LaTeX et provoque un décalage du contenu.
% \begin{examentab}
% \end{examentab}
\newenvironment{examentab}{%
  \ifbool{examenmode}%
    {\begin{tcolorbox}[
        colback=SableExamen,
        colframe=JauneExamen,
        boxrule=1pt,
        arc=2pt,
        left=6pt, right=6pt, top=4pt, bottom=4pt
      ]}%
    {}% OFF : rien
}{%
  \ifbool{examenmode}%
    {\end{tcolorbox}}%
    {}% OFF : rien
}

% \ligneexamen : fond sable sur une ligne de tableau (même couleur qu'examenbloc)
% Respecte ExamenModeOn/Off. À placer en début de ligne, avant le contenu.
% Usage : \ligneexamen Colonne A & Colonne B \\
\newcommand{\ligneexamen}{%
  \ifbool{examenmode}{\rowcolor{SableExamen}}{}%
}

% ---------------------------------------------------------------
% ---------------------------------------------------------------
\RequirePackage{makeidx}
\makeindex

% ---------------------------------------------------------------
% Liens
% ---------------------------------------------------------------
\RequirePackage{hyperref}

% ---------------------------------------------------------------
% Table des matières : 2 niveaux
% ---------------------------------------------------------------
\setcounter{tocdepth}{2}

% ---------------------------------------------------------------
% Métadonnées cours
% ---------------------------------------------------------------
\newcommand{\CoursLieu}{}
\newcommand{\CoursSigle}{}
\newcommand{\CoursNom}{}
\newcommand{\CoursSession}{}
\newcommand{\CoursProfPrenom}{}
\newcommand{\CoursProfNom}{}
\newcommand{\CoursCoordonnateurPrenom}{}
\newcommand{\CoursCoordonnateurNom}{}
\newcommand{\CoursAbstract}{}
\newif\ifCoursCoordonnateurVide
\newcommand{\CourseSetup}[9]{%
  \renewcommand{\CoursLieu}{#1}%
  \renewcommand{\CoursSigle}{#2}%
  \renewcommand{\CoursNom}{#3}%
  \renewcommand{\CoursSession}{#4}%
  \renewcommand{\CoursProfPrenom}{#5}%
  \renewcommand{\CoursProfNom}{#6}%
  \renewcommand{\CoursCoordonnateurPrenom}{#7}%
  \renewcommand{\CoursCoordonnateurNom}{#8}%
  \renewcommand{\CoursAbstract}{#9}%
}

% ---------------------------------------------------------------
% Page de titre
% ---------------------------------------------------------------
\newcommand{\CourseMakeTitle}{%
  \hypersetup{%
    pdftitle={Notes de cours : \CoursSigle\ -- \CoursNom},%
	pdfauthor={Alexandre Pachot},%
  }%
  \title{%
    \CoursNom\thanks{\CoursLieu\ -- \CoursSigle\ -- \CoursSession}%
  }%
  \author{%
    \CoursProfPrenom\ \textsc{\CoursProfNom}%
    \CoursCoordonnateurVidetrue
    \ifx\CoursCoordonnateurPrenom\@empty\else\CoursCoordonnateurVidefalse\fi
    \ifx\CoursCoordonnateurNom\@empty\else\CoursCoordonnateurVidefalse\fi
    \ifCoursCoordonnateurVide\else
      \thanks{Coordonnateur~: \CoursCoordonnateurPrenom\ \textsc{\CoursCoordonnateurNom}}%
    \fi
  }
}

% ---------------------------------------------------------------
% En-têtes / pieds de page
% ---------------------------------------------------------------
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[LE]{\CoursSigle\ -- \CoursNom} % Pages paires (Even)
\fancyhead[RO]{\CoursSigle\ -- \CoursNom} % Pages impairs (Odd)
\fancyfoot[C]{\thepage}
%\renewcommand{\headrulewidth}{0pt}
%\renewcommand{\footrulewidth}{0pt}
