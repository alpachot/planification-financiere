% File: coursnotes.cls
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{coursnotes}[2026/03/01 Notes de cours]

\LoadClass[10pt]{article}
%\LoadClass[12pt]{article}
%\LoadClass[12pt]{report}

% ---------------------------------------------------------------
% Encodage et langue
% ---------------------------------------------------------------
\usepackage{fontspec}
\usepackage[french]{babel}

% ---------------------------------------------------------------
% Police
% ---------------------------------------------------------------
%\setmainfont{Latin Modern Roman}[
%  SmallCapsFont = {Latin Modern Roman Caps},
%]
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
\usepackage{amsmath}
\usepackage{amssymb}

% ---------------------------------------------------------------
% Tableaux
% ---------------------------------------------------------------
%\usepackage{array}
\usepackage{tabularx}
\usepackage{booktabs}% \toprule, \midrule, \bottomrule
%\usepackage{multirow}% \multirow
%\usepackage{makecell}% \makecell[alignement]{contenu}

% ---------------------------------------------------------------
% Mise en page
% ---------------------------------------------------------------
\usepackage[letterpaper, margin=0.5in, includeheadfoot]{geometry}
%\geometry{showframe}
\usepackage{setspace}% \onehalfspacing \doublespacing \setstretch{1.05}
%\usepackage{layout}%\layout

% ---------------------------------------------------------------
% Micro-typographie
% ---------------------------------------------------------------
\usepackage{microtype}

% ---------------------------------------------------------------
% Outils divers
% ---------------------------------------------------------------
\usepackage{caption}
\usepackage{lipsum}

% ---------------------------------------------------------------
% Couleurs
% ---------------------------------------------------------------
\usepackage{xcolor}

% ---------------------------------------------------------------
% Index
% ---------------------------------------------------------------
\usepackage{makeidx}
\makeindex

% ---------------------------------------------------------------
% Liens
% ---------------------------------------------------------------
\usepackage{hyperref}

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
    \thanks{Coordonnateur~: \CoursCoordonnateurPrenom\ \textsc{\CoursCoordonnateurNom}}%
  }
}

% ---------------------------------------------------------------
% En-têtes / pieds de page
% ---------------------------------------------------------------
\usepackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\CoursSigle\ -- \CoursNom}
\fancyfoot[C]{\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
