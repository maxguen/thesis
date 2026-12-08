%%
%% This is file `dms.cls',
%% originally generated with the docstrip utility.
%%
%% The original source files were:
%%
%% dms.dtx  (with options: `classe')
%%
%%% ====================================================================
%%%  @LaTeX-file{
%%%     filename        = "dms.dtx",
%%%     author    = "Nicolas Beauchemin, Damien Rioux-Lavoie, Victor Fardel, Jonathan Godin",
%%%     copyright = "Copyright (C) 2000, DMS
%%%                  all rights reserved.  Copying of this file is
%%%                  authorized only if either:
%%%                  (1) you make absolutely no changes to your copy,
%%%                  including name; OR
%%%                  (2) if you do make changes, you first rename it
%%%                  to some other name.",
%%%     address   = "Département de Mathématiques et de Statistique",
%%%     telephone = "514-343-6705",
%%%     FAX       = "514-343-5700",
%%%     email     = "aide@dms.umontreal.ca (Internet)",
%%%     keywords  = "latex, amslatex, ams-latex, theorem",
%%%     abstract  = " Ce fichier est un package conçu pour être
%%%                  utilisé avec la version de LaTeX2e 1995/06/01. Il
%%%                  est prévue pour la classe ``amsbook''. Il en
%%%                  modifie le format des pages, l'entête des
%%%                  sections, etc, afin d'être  conforme au modèle de
%%%                  mémoire de maîtrise de l'Université de
%%%                  Montréal. Finalement ce fichier est grandement
%%%                  inspiré du fichier amsclass.dtx.",
%%%     docstring = "The checksum field contains: CRC-16 checksum,
%%%                  word count, line count, and character count, as
%%%                  produced by Robert Solovay's checksum utility."}
%%%  ====================================================================
%%%
%%%  Modernisation (2024): remplacement des commandes obsolètes LaTeX 2.09
%%%  (\rm, \bf, \it, \sl, \sc, \tt) par leurs équivalents LaTeX2e
%%%  (\rmfamily, \bfseries, \itshape, \slshape, \scshape, \ttfamily),
%%%  correction de \errmsg → \PackageError, guillemets via textcomp,
%%%  et nettoyage syntaxique général.

%% ====================================================================
%% IDENTIFICATION ET CHARGEMENT DE LA CLASSE DE BASE
%% ====================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dms}[2024/01/01 2.3 Classe DMS modernisée]

%% --- Déclaration des booléens internes ---
\newif\iftagsleft@
\newif\ifphd@
\newif\ifmaitrise@
\newif\ifrapport@
\newif\iftravail@
\newif\ifnobabel@
\newif\ifinitial@
\newif\ifrectoverso@
\newif\ifpagetitreart@

%% --- Options de classe ---
\DeclareOption{twoside}{\rectoverso@true}
\DeclareOption{nobabel}{\nobabel@true}
\DeclareOption{phd}{\phd@true}
\DeclareOption{maitrise}{\maitrise@true}
\DeclareOption{rapport}{\rapport@true}
\DeclareOption{travaildirige}{\travail@true}
\DeclareOption{initial}{\initial@true}
\DeclareOption{leqno}{\tagsleft@true}
\DeclareOption{reqno}{\tagsleft@false}
\DeclareOption{pagetitreart}{\pagetitreart@true}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{amsbook}}
\ProcessOptions\relax

%% Transmission des options de numérotation des équations
\iftagsleft@
  \PassOptionsToClass{leqno}{amsbook}
\else
  \PassOptionsToClass{reqno}{amsbook}
\fi

%% Transmission du mode recto-verso
\ifrectoverso@
  \PassOptionsToClass{twoside}{amsbook}
\else
  \PassOptionsToClass{oneside}{amsbook}
\fi

%% Détermination du nom de classe courant (compatibilité interne)
\def\@tempa#1#2\@nil{\edef\@classname{#1}}
\expandafter\@tempa\@currnamestack{}{}{}​\@nil
\ifx\@classname\@empty \edef\@classname{\@currname}\fi

\LoadClass{amsbook}

%% Taille de police supplémentaire (\HUGE non définie par amsbook)
\newcommand\HUGE{\@xsetfontsize\HUGE{12}}

%% ====================================================================
%% CHAÎNES MULTILINGUES (FRANÇAIS / ANGLAIS)
%% ====================================================================
%%
%% Convention de nommage : chaque chaîne \nomvar est déclinée en
%% \nomvarfr (français) et \nomvaren (anglais). La commande \francais
%% ou \anglais bascule l'ensemble via \dopolyglot.

\edef\partnamefr{Partie}
\edef\partnameen{Part}

\edef\dmschapternamefr{Chapitre}
\edef\dmschapternameen{Chapter}

\edef\appendixnamefr{Annexe}
\edef\appendixnameen{Appendix}

\edef\bibnamefr{Bibliographie}
\edef\bibnameen{Bibliography}

\edef\dms@etfr{ et}
\edef\dms@eten{, and}

\edef\dmslistfigurenamefr{Liste des figures}
\edef\dmslistfigurenameen{List of figures}

\edef\dmslisttablenamefr{Liste des tableaux}
\edef\dmslisttablenameen{List of tables}

\edef\lemmanamefr{Lemme}
\edef\lemmanameen{Lemma}

\edef\corollarynamefr{Corollaire}
\edef\corollarynameen{Corollary}

\edef\examplenamefr{Exemple}
\edef\examplenameen{Example}

\edef\remarknamefr{Remarque}
\edef\remarknameen{Remark}

\edef\tablenamefr{Tableau}
\edef\tablenameen{Table}

\edef\dmscontentsnamefr{Table des mati\noexpand\`eres}
\edef\dmscontentsnameen{Contents}

\edef\revuemsgfr{Cet article a \noexpand\'et\noexpand\'e soumis dans }
\edef\revuemsgen{This article was submitted in }

\edef\contribmsgfr{Les principales contributions de
  \noexpand\authors\ \noexpand\`a cet article sont pr\noexpand\'esent\noexpand\'ees.}
\edef\contribmsgen{The main contributions of
  \noexpand\authors\ for this articles are presented.}

\edef\dms@articlenamefr{article}
\edef\dms@articlenameen{article}

\edef\dms@parnamefr{par}
\edef\dms@parnameen{by}

%% Chaînes définies à \AtBeginDocument (inputenc est alors chargé)
\AtBeginDocument{
  \edef\refnamefr{Références bibliographiques}
  \edef\refnameen{References}

  \edef\revuemsgfr{Cet article a été soumis dans }
  \edef\revuemsgen{This article was submitted in }
  \edef\revuenodefault{NODEFAULT}

  \edef\contribmsgfr{Les principales contributions de
    \noexpand\authors\ \`a cet article sont présentées.}
  \edef\contribmsgen{The main contributions of
    \noexpand\authors\ for this articles are presented.}

  \edef\keywordsfr{Mots clés}
  \edef\keywordsen{Keywords}

  \edef\dmscontentsnamefr{Table des mati\`eres}
  \edef\dmscontentsnameen{Contents}

  \edef\abstractnamefr{Résumé}
  \edef\abstractnameen{Abstract}

  \edef\theoremnamefr{Théor\`eme}
  \edef\theoremnameen{Theorem}

  \edef\algonamefr{Algorithme}
  \edef\algonameen{Algorithm}

  \edef\definitionnamefr{Définition}
  \edef\definitionnameen{Definition}

  \edef\problemnamefr{Probl\`eme}
  \edef\problemnameen{Problem}

  \edef\proofnamefr{Démonstration}
  \edef\proofnameen{Proof}

  %% Ordinaux français (minuscules)
  \edef\premierfr{premier}      \edef\deuxiemefr{deuxi\`eme}    \edef\troisiemefr{troisi\`eme}
  \edef\quatriemefr{quatri\`eme} \edef\cinquiemefr{cinqui\`eme} \edef\sixiemefr{sixi\`eme}
  \edef\septiemefr{septi\`eme}  \edef\huitiemefr{huiti\`eme}   \edef\neuviemefr{neuvi\`eme}
  \edef\dixiemefr{dixi\`eme}    \edef\onziemefr{onzi\`eme}     \edef\douziemefr{douzi\`eme}
  \edef\treiziemefr{treizi\`eme} \edef\quatorziemefr{quatorzi\`eme} \edef\quinziemefr{quinzi\`eme}
  \edef\seiziemefr{seizi\`eme}  \edef\dixseptiemefr{dix-septi\`eme} \edef\dixhuitiemefr{dix-huiti\`eme}
  \edef\dixneuviemefr{dix-neuvi\`eme} \edef\vingtiemefr{vingti\`eme}

  %% Ordinaux français (majuscules)
  \edef\Premierfr{Premier}       \edef\Deuxiemefr{Deuxi\`eme}    \edef\Troisiemefr{Troisi\`eme}
  \edef\Quatriemefr{Quatri\`eme} \edef\Cinquiemefr{Cinqui\`eme} \edef\Sixiemefr{Sixi\`eme}
  \edef\Septiemefr{Septi\`eme}  \edef\Huitiemefr{Huiti\`eme}   \edef\Neuviemefr{Neuvi\`eme}
  \edef\Dixiemefr{Dixi\`eme}    \edef\Onziemefr{Onzi\`eme}     \edef\Douziemefr{Douzi\`eme}
  \edef\Treiziemefr{Treizi\`eme} \edef\Quatorziemefr{Quatorzi\`eme} \edef\Quinziemefr{Quinzi\`eme}
  \edef\Seiziemefr{Seizi\`eme}  \edef\Dixseptiemefr{Dix-septi\`eme} \edef\Dixhuitiemefr{Dix-huiti\`eme}
  \edef\Dixneuviemefr{Dix-neuvi\`eme} \edef\Vingtiemefr{Vingti\`eme}
}% fin \AtBeginDocument

%% ====================================================================
%% ENTRÉES DE TABLE DES MATIÈRES POUR PARTIES ET ARTICLES
%% ====================================================================

\def\parttocentryfr{{\ifcase\value{part}\or Premi\`ere\or Deuxi\`eme\or
   Troisi\`eme\or Quatri\`eme\or Cinqui\`eme\or Sixi\`eme\or
   Septi\`eme\or Huiti\`eme\or Neuvi\`eme\or Dixi\`eme\or Onzi\`eme\or
   Douzi\`eme\or Treizi\`eme\or Quatorzi\`eme\or Quinzi\`eme\or
   Seizi\`eme\or Dix-septi\`eme\or Dix-huiti\`eme\or Dix-neuvi\`eme\or
   Vingti\`eme\fi}\space partie.}
\def\parttocentryen{\partname\ \thepart.}

\def\articletocentryfr{\ifcase\value{article}\or Premier\or Deuxi\`eme\or
   Troisi\`eme\or Quatri\`eme\or Cinqui\`eme\or Sixi\`eme\or
   Septi\`eme\or Huiti\`eme\or Neuvi\`eme\or Dixi\`eme\or Onzi\`eme\or
   Douzi\`eme\or Treizi\`eme\or Quatorzi\`eme\or Quinzi\`eme\or
   Seizi\`eme\or Dix-septi\`eme\or Dix-huiti\`eme\or Dix-neuvi\`eme\or
   Vingti\`eme\fi}

%% \ordinal{N} : ordinal français (minuscule) correspondant au numéro N
%% Supporte aussi les références croisées via \ref{}
\def\ordinal#1{%
  \def\dms@a##1\ref##2fin{##1}%
  \expandafter\def\expandafter\dms@b\expandafter{\dms@a#1\ref{}fin}%
  \ifx\dms@b\empty
    \def\dms@a##1\ref##2fin{##2}%
    \edef\temp{\expandafter\getrefnumber\expandafter{\dms@a#1fin}}%
  \else
    \def\temp{#1}%
  \fi
  \expandafter\ifcase\temp
    ??\or \premier\or \deuxieme\or \troisieme\or
    \quatrieme\or \cinquieme\or \sixieme\or \septieme\or \huitieme\or
    \neuvieme\or \dixieme\or \onzieme\or \douzieme\or \treizieme\or
    \quatorzieme\or \quinzieme\or \seizieme\or \dixseptieme\or
    \dixhuitieme\or \dixneuvieme\or \vingtieme
  \else ??\fi}

%% Ordinaux anglais (minuscules)
\def\premieren{first}       \def\deuxiemeen{second}    \def\troisiemeen{third}
\def\quatriemeen{fourth}    \def\cinquiemeen{fifth}    \def\sixiemeen{sixth}
\def\septiemeen{seventh}    \def\huitiemeen{eighth}    \def\neuviemeen{ninth}
\def\dixiemeen{tenth}       \def\onziemeen{eleventh}   \def\douziemeen{twelfth}
\def\treiziemeen{thirteenth} \def\quatorziemeen{fourteenth} \def\quinziemeen{fifteenth}
\def\seiziemeen{sixteenth}  \def\dixseptiemeen{seventeenth} \def\dixhuitiemeen{eighteenth}
\def\dixneuviemeen{nineteenth} \def\vingtiemeen{twentieth}

%% \Ordinal{N} : ordinal français (majuscule)
\def\Ordinal#1{%
  \def\dms@a##1\ref##2fin{##1}%
  \expandafter\def\expandafter\dms@b\expandafter{\dms@a#1\ref{}fin}%
  \ifx\dms@b\empty
    \def\dms@a##1\ref##2fin{##2}%
    \edef\temp{\expandafter\getrefnumber\expandafter{\dms@a#1fin}}%
  \else
    \def\temp{#1}%
  \fi
  \expandafter\ifcase\temp
    ??\or \Premier\or \Deuxieme\or \Troisieme\or
    \Quatrieme\or \Cinquieme\or \Sixieme\or \Septieme\or \Huitieme\or
    \Neuvieme\or \Dixieme\or \Onzieme\or \Douzieme\or \Treizieme\or
    \Quatorzieme\or \Quinzieme\or \Seizieme\or \Dixseptieme\or
    \Dixhuitieme\or \Dixneuvieme\or \Vingtieme
  \else ??\fi}

%% Ordinaux anglais (majuscules)
\def\Premieren{First}       \def\Deuxiemeen{Second}    \def\Troisiemeen{Third}
\def\Quatriemeen{Fourth}    \def\Cinquiemeen{Fifth}    \def\Sixiemeen{Sixth}
\def\Septiemeen{Seventh}    \def\Huitiemeen{Eighth}    \def\Neuviemeen{Ninth}
\def\Dixiemeen{Tenth}       \def\Onziemeen{Eleventh}   \def\Douziemeen{Twelfth}
\def\Treiziemeen{Thirteenth} \def\Quatorziemeen{Fourteenth} \def\Quinziemeen{Fifteenth}
\def\Seiziemeen{Sixteenth}  \def\Dixseptiemeen{Seventeenth} \def\Dixhuitiemeen{Eighteenth}
\def\Dixneuviemeen{Nineteenth} \def\Vingtiemeen{Twentieth}

\def\articletocentryen{\ifcase\value{article}\or First\or Second\or
    Third\or Fourth\or Fifth\or Sixth\or Seventh\or Eighth\or Ninth\or
    Tenth\or Eleventh\or Twelfth\or Thirteenth\or Fourteenth\fi}

%% ====================================================================
%% SYSTÈME POLYGLOTTE (BASCULE FRANÇAIS / ANGLAIS)
%% ====================================================================

\newcount\escapecount

%% Liste des macros gérées par le système polyglotte.
%% Chaque \do\mamacro bascule \mamacro selon la langue active.
\def\dopolyglot{%
  \do\partname \do\dmschaptername \do\appendixname \do\bibname \do\refname
  \do\dms@et \do\keywords \do\dmscontentsname \do\dmslistfigurename \do\dmslisttablename
  \do\theoremname \do\algoname \do\definitionname \do\lemmaname \do\abstractname
  \do\problemname \do\corollaryname \do\examplename \do\remarkname \do\proofname
  \do\revuemsg \do\contribmsg \do\dms@articlename \do\dms@parname \do\tablename
  \do\Premier \do\Deuxieme \do\Troisieme \do\Quatrieme \do\Cinquieme \do\Sixieme
  \do\Septieme \do\Huitieme \do\Neuvieme \do\Dixieme \do\Onzieme \do\Douzieme
  \do\Treizieme \do\Quatorzieme \do\Quinzieme \do\Seizieme \do\Dixseptieme \do\Dixhuitieme
  \do\Dixneuvieme \do\Vingtieme
  \do\premier \do\deuxieme \do\troisieme \do\quatrieme \do\cinquieme \do\sixieme
  \do\septieme \do\huitieme \do\neuvieme \do\dixieme \do\onzieme \do\douzieme
  \do\treizieme \do\quatorzieme \do\quinzieme \do\seizieme \do\dixseptieme \do\dixhuitieme
  \do\dixneuvieme \do\vingtieme
}

%% --- Vérification du support du français ---
\ifx\undefined\l@french
  \ifx\undefined\lang@french
    \PackageError{dms}{Le francais n'est pas installe}{%
      Assurez-vous que les packages pour le francais soient installes.}
    \def\dms@apostrophelccode{0}
    \def\l@language{0}
  \else
    \let\l@french=\lang@french
    \def\dms@apostrophelccode{39}
  \fi
\else
  \def\dms@apostrophelccode{39}
\fi

%% Bascule interne vers le français (sans écriture dans la TOC)
\def\@francais{%
  \escapecount=\escapechar
  \escapechar=-1
  \def\do##1{\edef##1{\csname\string##1fr\endcsname}}%
  \dopolyglot
  \def\bibname{Références}%
  \escapechar=\escapecount
  \language\l@french
  \lccode`'=\dms@apostrophelccode
  \lefthyphenmin=2
  \righthyphenmin=3
  \let\parttocentry\parttocentryfr
  \let\articletocentry=\articletocentryfr
}
%% Bascule publique vers le français (avec écriture dans la TOC)
\def\francais{%
  \@francais
  \addtocontents{toc}{\protect\@francais}%
}
\let\@fr\francais

%% --- Vérification du support de l'anglais ---
\ifx\undefined\l@english
  \ifx\undefined\lang@english
    \PackageError{dms}{L'anglais n'est pas installe}{%
      Assurez-vous que les packages pour l'anglais soient installes.}
    \def\l@language{0}
  \else
    \let\l@english=\lang@english
  \fi
\fi

%% Bascule interne vers l'anglais
\def\@anglais{%
  \escapecount=\escapechar
  \escapechar=-1
  \def\do##1{\edef##1{\csname\string##1en\endcsname}}%
  \dopolyglot
  \def\bibname{References}%
  \escapechar=\escapecount
  \language\l@english
  \lccode`'=0
  \lefthyphenmin=2
  \righthyphenmin=3
  \let\parttocentry\parttocentryen
  \let\articletocentry=\articletocentryen
}
%% Bascule publique vers l'anglais
\def\anglais{%
  \@anglais
  \addtocontents{toc}{\protect\@anglais}%
}
\let\@en\anglais
\ifx\undefined\english \def\english{\anglais}\fi

%% ====================================================================
%% SYSTÈME D'EN-TÊTES DYNAMIQUES (POLYGLOT)
%% ====================================================================

\newif\ifentetedynamique
\global\entetedynamiquefalse

\def\entetedynamique{%
  \entetedynamiquetrue
  \polyglotlet\chaptername=\dmschaptername
  \addtopolyglot\chaptername
  \polyglotlet\contentsname=\dmscontentsname
  \addtopolyglot\contentsname
  \polyglotlet\listtablename=\dmslisttablename
  \addtopolyglot\listtablename
  \polyglotlet\listfigurename=\dmslistfigurename
  \addtopolyglot\listfigurename
}

%% Ajout d'une macro à la liste polyglotte
%% (#1 doit être de la forme \mamacro, avec \mamacrofr et \mamacroen définies)
\def\addtopolyglot#1{%
  \expandafter\def\expandafter\dopolyglot\expandafter{\dopolyglot \do#1}}

%% Assignation bilingue : \polyglotlet\cible=\source copie les variantes fr/en
\def\polyglotlet#1{\def\@polyarg{#1}\futurelet\next\@polylet}
\def\@polylet{\bgroup
  \ifx\next=
    \aftergroup\@polyletegal
  \else
    \aftergroup\@polyletsansegal
  \fi
  \expandafter\egroup\@polyarg
}
\def\@polyletegal#1=#2{\@polyglotlet{#1}{#2}}
\def\@polyglotlet#1#2{%
  \escapecount=\escapechar
  \escapechar=-1
  \expandafter\let\csname\string#1fr\expandafter\endcsname
                  \csname\string#2fr\endcsname
  \expandafter\let\csname\string#1en\expandafter\endcsname
                  \csname\string#2en\endcsname
  \escapechar=\escapecount
  \let#1=#2%
}
\let\@polyletsansegal=\@polyglotlet

%% Sélection de langue par nom : \uselanguage{francais} ou \uselanguage{anglais}
\def\uselanguage#1{\csname #1\endcsname}

%% Création d'environnements de langue : \envlangue{fr} → environnement fr
\def\envlangue#1{%
  \newenvironment{#1}{\begingroup\uselanguage{#1}}{\endgroup}%
}
\envlangue{fr}
\envlangue{en}

%% ====================================================================
%% GUILLEMETS FRANÇAIS
%% ====================================================================
%%
%% Note : utilise une fonte EC (ecrm1200) pour les guillemets chevrons.
%% Alternative recommandée avec csquotes ou babel : \og et \fg.

\font\ecrm=ecrm1200
\def\guillemetouvrant{{\ecrm\char19}}
\def\guillemetfermant{{\ecrm\char20}}

%% ====================================================================
%% MODE SANS BABEL (\ifnobabel@)
%% ====================================================================

\ifnobabel@
  \def\chaptername{CHAPTER}
  \def\thechapter{\arabic{chapter}}
  \def\appendixname{APPENDIX}
\fi

%% ====================================================================
%% MISE EN PAGE (MARGES ET ESPACEMENTS)
%% ====================================================================

\voffset=0pt        % 1 pouce (2.54 cm) de marge en haut, fourni par le driver
\headheight=12pt
\headsep=16pt
\footskip=36pt
\textheight=656pt
\topskip=10pt
\topmargin=-29pt
\textwidth=470pt
\columnsep=10pt
\columnseprule=0pt
\oddsidemargin=0pt
\evensidemargin=0pt
\hoffset=0pt
\marginparwidth=0pt
\marginparsep=0pt
\marginparpush=5pt

%% ====================================================================
%% STYLES DE PAGE (EN-TÊTES ET PIEDS DE PAGE)
%% ====================================================================

\def\ps@headings{\ps@empty
  \def\@evenhead{\hfil}%
  \let\@oddhead\@evenhead
  \def\@oddfoot{\hss\normalfont\normalsize\rmfamily\thepage\hss}
  \let\@evenfoot\@oddfoot
  \let\@mkboth\markboth
  \def\partmark{\@secmark\markboth\partrunhead\partname}%
  \def\chaptermark{\@secmark\markboth\chapterrunhead{}}%
  \def\sectionmark{\@secmark\markright\sectionrunhead\sectionname}%
}

\def\ps@firstheadings{%
  \let\@mkboth\@gobbletwo
  \def\@oddhead{\hfil}
  \let\@evenhead\@oddhead
  \def\@oddfoot{\hss\normalfont\normalsize\rmfamily\thepage\hss}
  \let\@evenfoot\@oddfoot
}

\def\ps@myheadings{%
  \let\@mkboth\@gobbletwo
  \let\@oddfoot\@empty
  \let\@evenfoot\@empty
  \def\@oddhead{\null\normalfont\normalsize\rmfamily\hfil{\thepage}}
  \def\@evenhead{\null\normalfont\normalsize\rmfamily{\thepage}\hfil\null}
}

\def\sh@rtauthor{}
\def\sh@rttitle{}

%% ====================================================================
%% MODE BROUILLON
%% ====================================================================
%%
%% \brouillon ajoute dans les en-têtes/pieds : version, date et heure.

\def\brouillon{%
  \def\ps@headings{%
    \let\@mkboth\@gobbletwo
    \let\partmark\@gobble \let\sectionmark\@gobble
    \let\chaptermark\@gobble \let\subsectionmark\@gobble
    \def\@oddfoot{\null\normalfont\footnotesize
                  \hfil[Version\,\@version: \todayfr---\hhmm\,]\hfil}
    \def\@evenfoot{\null\normalfont\footnotesize
                   \hfil[Version\,\@version: \todayfr---\hhmm\,]\hfil}
    \def\@evenhead{\normalfont\normalsize\rmfamily
                   \rlap{\thepage}\hfil{\sh@rtauthor}\hfil}
    \def\@oddhead{\normalfont\normalsize\rmfamily
                  \hfil{\sh@rttitle}\hfil\llap{\thepage}}
  }%
  \def\ps@myheadings{%
    \let\@mkboth\@gobbletwo
    \def\@oddfoot{\null\normalfont\footnotesize
                  \hfil[Version\,\@version: \todayfr---\hhmm\,]\hfil}
    \def\@evenfoot{\null\normalfont\footnotesize
                   \hfil[Version\,\@version: \todayfr---\hhmm\,]\hfil}
    \def\@oddhead{\null\normalfont\normalsize\rmfamily\hfil\thepage}
    \def\@evenhead{\normalfont\normalsize\rmfamily\thepage\hfil\null}
  }%
  \def\ps@firstheadings{%
    \let\@mkboth\@gobbletwo
    \let\partmark\@gobble \let\sectionmark\@gobble
    \let\chaptermark\@gobble \let\subsectionmark\@gobble
    \def\@oddfoot{\null\normalfont\footnotesize
                  \hfil[Version\,\@version: \todayfr---\hhmm\,]\hfil}
    \def\@evenfoot{\null\normalfont\footnotesize
                   \hfil[Version\,\@version: \todayfr---\hhmm\,]\hfil}
    \let\@evenhead\@empty \let\@oddhead\@empty
  }%
  \ps@headings
}

%% Affichage de l'heure courante au format HH:MM (arithmétique TeX pur)
\def\hhmm{%
  \count1=\time
  \count2=\count1
  \divide\count1 by 60
  \count3=\count1
  \multiply\count1 by 60
  \advance\count2 by -\count1
  \number\count3:\number\count2
}

%% ====================================================================
%% SAUVEGARDE DU BASELINESKIP INITIAL
%% ====================================================================

\edef\@baselineskip@original{\the\baselineskip}
\def\restorebaselineskip{\baselineskip=\@baselineskip@original}

%% ====================================================================
%% COMMANDES DE PAGE DE TITRE — MÉTADONNÉES
%% ====================================================================

\renewcommand{\title}[2][]{\gdef\@title{#2}}
\let\titre=\title

\def\soustitre#1{\gdef\@soustitre{#1}}
\let\@soustitre\@empty
\let\subtitle=\soustitre

%% Nom affiché dans la mention de copyright
\def\copyrightname#1{\def\@copyrightname{{\scshape#1}}}
\def\@copyrightname{{\ttfamily\string\author}} % rappel si \author non défini

\renewcommand{\author}[1]{%
  \global\edef\authors{#1}%
  \g@addto@macro\addresses{\author{}}%
  \def\@copyrightname{#1}%
}

\let\authors\@empty \let\addresses\@empty

\def\mdate#1{\def\@mdate{{#1}}}
\def\@mdate{}

\def\version#1{\def\@version{{#1}}}
\version{0}

\def\university#1{\def\@university{{\normalfont#1}}}
\university{{Université de Montréal}}

\def\faculty#1{\def\@facultyto{{\normalfont\rmfamily#1}}}
\def\facultyto#1{\def\@facultyto{{\normalfont\rmfamily#1}}}
\facultyto{{\rmfamily Faculté des arts et des sciences}}
\let\@faculty=\@facultyto

\def\department#1{\def\@department{{\normalfont\rmfamily#1}}}
\def\@department{ Département d'histoire}

\def\date#1{\def\@date{{\normalfont\rmfamily#1}}}
\def\@date{}

\def\copyrightyear#1{\def\@copyrightyear{{\normalfont#1}}}
\def\@copyrightyear{}

%% Ligne de copyright centrée
\def\copyrightline{%
  \centerline{${}^{\text{\copyright}}$%
    \ifx\@copyrightname\empty
      {..........},%
    \else
      {\@copyrightname},%
    \fi
    \space\@copyrightyear}%
}

%% Grade académique (défaut selon l'option de classe)
\def\degree#1{\def\@degree{{\normalfont\rmfamily\small#1}}}
\ifmaitrise@ \def\@degree{Ma\^itre \`es sciences (M.Sc.)} \fi
\ifrapport@  \def\@degree{Ma\^itre \`es sciences (M.Sc.)} \fi
\iftravail@  \def\@degree{Ma\^itre \`es sciences (M.Sc.)} \fi
\ifphd@      \def\@degree{Philosophi\ae\ Doctor (Ph.D.)}  \fi

\def\orientation#1{\def\@orientation{{\normalfont\rmfamily\small#1}}}
\def\@orientation{}

\def\sujet#1{\def\@sujet{{\normalfont\rmfamily\small#1}}}
\def\@sujet{histoire}

%% Membres du jury
\def\president#1{\def\@president{{\normalfont\bfseries#1}}}
\def\@president{}

\def\directeur#1{\def\@directeur{{\normalfont\bfseries#1}}}
\def\@directeur{}

\def\codirecteur#1{\def\@codirecteur{{\normalfont\bfseries#1}}}
\def\@codirecteur{}

\def\codirecteurs#1{\def\@codirecteurs{{\normalfont\bfseries#1}}}
\def\@codirecteurs{}

\def\membrejury#1{\def\@membrejury{{\normalfont\bfseries#1}}}
\def\@membrejury{}

\def\membresjury#1{\def\@membresjury{{\normalfont\bfseries#1}}}
\def\@membresjury{}

\def\plusmembresjury#1{\def\@plusmembresjury{{\normalfont\bfseries#1}}}
\def\@plusmembresjury{}

\def\examinateur#1{\def\@examinateur{{\normalfont\bfseries#1}}}
\def\@examinateur{}

\def\repdoyen#1{\def\@repdoyen{{\normalfont\bfseries#1}}}
\def\@repdoyen{}

\def\dateacceptation#1{\def\@dateacceptation{{\normalfont\slshape#1}}}
\def\@dateacceptation{}

%% ====================================================================
%% DATE EN FRANÇAIS
%% ====================================================================

\def\Year{\number\year}
\def\Todayfr{\space\MoYrfr}
\def\todayfr{\space\moyrfr}

\def\moyrfr{%
  \ifcase\month\or
    janvier\or février\or mars\or avril\or mai\or juin\or
    juillet\or août\or septembre\or octobre\or novembre\or décembre
  \fi
  \space\number\year}

\def\MoYrfr{%
  \ifcase\month\or
    Janvier\or Février\or Mars\or Avril\or Mai\or Juin\or
    Juillet\or Août\or Septembre\or Octobre\or Novembre\or Décembre
  \fi
  \space\number\year}

%% ====================================================================
%% PAGE DE TITRE — PREMIÈRE PAGE (\@maketitle)
%% ====================================================================

\def\maketitle{\par
  \@topnum\z@
  \ifx\@empty\sh@rtauthor \let\sh@rtauthor\sh@rttitle\fi
  \begingroup
  \@maketitle
  \endgroup
  \thispagestyle{empty}%
  \c@footnote\z@
  \def\do##1{\let##1\undefined}%
  \do\maketitle \do\@maketitle
  \let\maketitle\@maketitletwo
}

\def\@maketitle{%
  \clearpage \thispagestyle{empty}%
  \begingroup
    \normalfont\normalsize
    \advance\topskip by -\headsep
    \advance\topskip by -\headheight
    \vskip12\p@\@plus12\p@
    \centerline{\@university}
    \vskip42\p@
    \vtop{\centering
      \bgroup\upshape\expandafter{\@title}\@@par\egroup
      \ifx\@empty\@soustitre\relax
      \else
        \vtop{\large\vrule width0pt height 20pt\slshape\@soustitre}%
      \fi
      \global\dimen@i=\prevdepth
    }%
    \prevdepth=\dimen@i
    \vskip-32pt
    \vfill
    \centerline{\rmfamily par}
    \ifx\@empty\authors
      \dms@erreur\author
    \else
      \vtop{\centering{\authors}\@@par\global\dimen@i=\prevdepth}\relax
      \prevdepth=\dimen@i
    \fi
    \vskip26\p@\@plus12\p@
    \vtop{\centering
      {\@department,
       \ifx\@empty\@faculty
         {Faculté des arts et des sciences}%
       \else
         \@faculty
       \fi
       \@@par}%
    }%
    \vfill
    \baselineskip9\p@
    \vtop{\centering\bgroup\rmfamily
      \ifmaitrise@ Mémoire présenté      \fi
      \ifrapport@  Rapport de stage présenté \fi
      \iftravail@  Travail dirigé présenté \fi
      \ifphd@      Th\`ese présentée         \fi
      en vue de l'obtention du grade de\\
      \@degree\space
      en\strut\\
      \ifx\@empty\@sujet
        \dms@erreur\sujet
      \else
        \@sujet
      \fi
      \ifx\@empty\@orientation\else Orientation \@orientation\fi
      \egroup
    }
    \vfill
    \centerline{\rmfamily\ifx\@empty\@date{\MoYrfr}\else\@date\fi}
    \@@par
    \vfill
    \copyrightline
  \endgroup
  \cleardoublepage
}

%% ====================================================================
%% PAGE DE TITRE — DEUXIÈME PAGE (\@maketitletwo, page de jury)
%% ====================================================================

\def\@maketitletwo{%
  \cleardoublepage\thispagestyle{empty}
  \begingroup
    \vskip12\p@\@plus6\p@
    \normalfont\normalsize
    \centerline{\bfseries\@university}
    \setbox0=\hbox{\rmfamily\@department, \@facultyto}
    \centerline{\copy0}
    \nointerlineskip
    \dimen0=\wd0
    \advance\dimen0 by 2pc
    \centerline{\vrule width \dimen0 height -3pt depth 3.3pt}
    \vskip18\p@\@plus12\p@
    \ifmaitrise@ \centerline{Ce mémoire intitulé}\fi
    \ifrapport@  \centerline{Ce rapport de stage intitulé}\fi
    \iftravail@  \centerline{Ce travail dirigé intitulé}\fi
    \ifphd@      {\centerline{\textit{Cette th\`ese intitulée}}}\fi
    \vskip12\p@\@plus6\p@
    \vtop{%
      \raggedcenter\bfseries
      \ifx\@empty\@title \dms@erreur\title\fi
      \expandafter\upshape\expandafter{\@title}\@@par
      \ifx\@soustitre\@empty\else
        \rmfamily
        \vskip1pc
        \setbox0=\hbox{\@soustitre}%
        \expandafter\upshape\expandafter{\unhbox0}\@@par
        \dimen0=\textwidth\advance\dimen0 by -60pt\relax
      \fi
      \global\dimen@i\prevdepth
    }
    \vskip18\p@\@plus12\p@\relax
    \ifmaitrise@ \centerline{présenté par}\fi
    \ifrapport@  \centerline{présenté par}\fi
    \iftravail@  \centerline{présenté par}\fi
    \ifphd@      \centerline{\textit{présentée par}}\fi
    \vskip10\p@\@plus6\p@
    \ifx\@empty\authors
      \dms@erreur\author
    \else
      \vtop{\centering\bfseries\authors\@@par\global\dimen@i\prevdepth}
      \prevdepth\dimen@i
    \fi
    \vskip34\p@\@plus12\p@
    \ifmaitrise@ \centerline{a été évalué par un jury composé des personnes suivantes :}\fi
    \ifrapport@  \centerline{a été évalué par un jury composé des personnes suivantes :}\fi
    \iftravail@  \centerline{a été évalué par un jury composé des personnes suivantes :}\fi
    \ifphd@      \centerline{\textit{A été évaluée par un jury composé des personnes suivantes}}\fi
    \par\vskip24\p@ plus 12pt minus 12pt\relax
    \baselineskip9\p@
    %% Bloc des membres du jury (hauteur fixe 11 cm)
    \vtop to 11cm{\centering
      %% Format d'une ligne : nom en gras, titre en petite police
      \def\lignemembre##1\titre##2{\vtop{\centering
        \escapecount=\escapechar
        \escapechar=-1
        \expandafter\def\expandafter\dms@temp\expandafter{\string##1}
        \escapechar=\escapecount
        \setbox0=\hbox{\csname\dms@temp\endcsname}
        \unhcopy0\strut\par
        {\footnotesize ##2}}}%
      %
      \lignemembre\@president\titre{Président(e)-rapporteur}
      \vfil
      \lignemembre\@directeur\titre{Directeur de recherche}
      \vfil
      \ifx\@codirecteur\empty\else
        \lignemembre\@codirecteur\titre{Codirecteur}
        \vfil
      \fi
      \ifx\@codirecteurs\empty\else
        \lignemembre\@codirecteurs\titre{Codirecteur}
        \vfil
      \fi
      \lignemembre\@membrejury\titre{Membre du jury}
      \vfil
      \ifx\@membresjury\empty\else
        \lignemembre\@membresjury\titre{Membre du jury}
        \vfil
      \fi
      \ifx\@plusmembresjury\empty\else
        \lignemembre\@plusmembresjury\titre{Membre du jury}
        \vfil
      \fi
      \ifphd@
        \lignemembre\@examinateur\titre{Examinateur externe}
        \vfil
      \fi
      %% Espacement de compensation selon les champs optionnels absents
      \ifx\@membresjury\empty    \par\vskip0pt plus .33fil\fi
      \ifx\@plusmembresjury\empty \par\vskip0pt plus .33fil\fi
      \ifx\@codirecteur\empty    \par\vskip0pt plus .33fil\fi
    }%
  \endgroup
}

%% ====================================================================
%% TITRE DE SECTION DANS \settitle (mémoires et rapports)
%% ====================================================================

\ifmaitrise@
  \def\@settitle{\begin{center}
    \baselineskip14\p@\relax\bfseries
    \uppercasenonmath\@title
    \@title
  \end{center}}
\fi
\ifrapport@
  \def\@settitle{\begin{center}
    \baselineskip14\p@\relax\bfseries
    \uppercasenonmath\@title
    \@title
  \end{center}}
\fi
\iftravail@
  \def\@settitle{\begin{center}
    \baselineskip14\p@\relax\bfseries
    \uppercasenonmath\@title
    \@title
  \end{center}}
\fi

%% ====================================================================
%% ENVIRONNEMENTS DE LISTE
%% ====================================================================

\def\titlepage{%
  \cleardoublepage
  \thispagestyle{empty}\setcounter{page}{0}}
\def\endtitlepage{\newpage}

\renewenvironment{enumerate}{%
  \ifnum\@enumdepth >3 \@toodeep\else
    \advance\@enumdepth\@ne
    \edef\@enumctr{enum\romannumeral\the\@enumdepth}%
    \list{\csname label\@enumctr\endcsname}{%
      \usecounter{\@enumctr}%
      \def\makelabel##1{\hss\llap{\rmfamily##1}}}%
  \fi
}{\endlist}

\renewenvironment{itemize}{%
  \ifnum\@itemdepth>3 \@toodeep
  \else
    \advance\@itemdepth\@ne
    \edef\@itemitem{labelitem\romannumeral\the\@itemdepth}%
    \list{\csname\@itemitem\endcsname}{%
      \partopsep6\p@
      \def\makelabel##1{\hss\llap{\rmfamily##1}}}%
  \fi
}{\endlist}

\AtBeginDocument{%
  \settowidth\leftmargini{\labelenumi\hskip\labelsep}%
  \advance\leftmargini by \normalparindent
  \settowidth\leftmarginii{\labelenumii\hskip\labelsep}%
  \ifphd@    \advance\leftmarginii by 15pt\fi
  \ifmaitrise@\advance\leftmarginii by 6pt\fi
  \ifrapport@ \advance\leftmarginii by 6pt\fi
  \iftravail@ \advance\leftmarginii by 6pt\fi
  \settowidth\leftmarginiii{\labelenumiii\hskip\labelsep}%
  \ifphd@    \advance\leftmarginiii by 12pt\fi
  \ifmaitrise@\advance\leftmarginiii by 6pt\fi
  \ifrapport@ \advance\leftmarginiii by 6pt\fi
  \iftravail@ \advance\leftmarginiii by 6pt\fi
  \settowidth\leftmarginiv{\labelenumiv\hskip\labelsep}%
  \advance\leftmarginiv by 10pt
  \leftmarginv=10pt
  \leftmarginvi=10pt
  \leftmargin=\leftmargini
  \labelsep=5pt
  \labelwidth=\leftmargini \advance\labelwidth-\labelsep
  \@listi}

\newskip\listisep
\listisep\smallskipamount
\def\@listI{%
  \leftmargin\leftmargini
  \parsep\z@skip
  \topsep\z@skip
  \itemsep\z@skip
}
\let\@listi\@listI
\@listi

%% ====================================================================
%% ENVIRONNEMENT QUOTE (CITATIONS AVEC GUILLEMETS FRANÇAIS)
%% ====================================================================

\def\Rel@x{\relax}

\renewenvironment{quote}[1][\relax]{%
  \bgroup
  \def\ArgI{#1}%
  \newdimen\temp \temp=\baselineskip
  \renewcommand{\baselinestretch}{1}\normalsize
  \advance\temp by -\baselineskip\par\vskip\temp
  \leftskip3\parindent\rightskip2\parindent
  \itshape\noindent\ignorespaces\guillemetouvrant
}{%
  \penalty10000\guillemetfermant\par
  \ifx\ArgI\Rel@x\else
    \noindent\null\hfill$\sim$ \ArgI\par
  \fi
  \egroup}

\newenvironment{quote*}[1][\relax]{%
  \bgroup
  \def\ArgI{#1}%
  \newdimen\temp \temp=\baselineskip
  \renewcommand{\baselinestretch}{1}\normalsize
  \advance\temp by -\baselineskip\par\vskip\temp
  \leftskip3\parindent\rightskip2\parindent
  \rmfamily\noindent\ignorespaces\guillemetouvrant
}{%
  \penalty10000\guillemetfermant\par
  \ifx\ArgI\Rel@x\else
    \noindent\null\hfill$\sim$ \ArgI\par
  \fi
  \egroup}

%% Paramètre de profondeur pour les boîtes de colonnes
\xdef\linestretch{2\baselineskip}

%% ====================================================================
%% ENVIRONNEMENTS DE TABLEAUX EN COLONNES MULTIPLES
%% ====================================================================

\def\@twocolumnlist#1#2{%
  \begingroup
  \ifx\colun\undefined\let\colun\relax\fi
  \ifx\coldeux\undefined\let\coldeux\relax\fi
  \parindent0pt
  \everycr{}%
  \def\\{\futurelet\next\action}%
  \def\action{\ifx\next[\expandafter\actionop\else\expandafter\actionsansop\fi}%
  \def\actionop[##1]{\cr\noalign{\vskip##1}}%
  \def\actionsansop{\cr}%
  \ifvmode\noindent\fi
  \halign to \textwidth\bgroup
    \hbox to #1{\hsize=#1\vtop{\colun ##}\hfil}%
    &\hbox to #2{\hsize=#2\vtop{\coldeux ##\hfil\vskip\linestretch\relax}\hfil}\cr
}
\def\@endtwocolumnlist{\egroup\endgroup}

\newenvironment{twocolumnlist}[2]
  {\@twocolumnlist{#1}{#2}}
  {\@endtwocolumnlist}

\def\@threecolumnlist#1#2#3{%
  \begingroup
  \ifx\colun\undefined\let\colun\relax\fi
  \ifx\coldeux\undefined\let\coldeux\relax\fi
  \ifx\coltrois\undefined\let\coltrois\relax\fi
  \parindent0pt
  \everycr{}%
  \def\\{\futurelet\next\action}%
  \def\action{\ifx\next[\expandafter\actionop\else\expandafter\actionsansop\fi}%
  \def\actionop[##1]{\cr\noalign{\vskip##1}}%
  \def\actionsansop{\cr}%
  \ifvmode\noindent\fi
  \halign to \textwidth\bgroup
    \hbox to #1{\hsize=#1\vtop{\colun ##}\hfil}%
    &\hbox to #2{\hsize=#2\vtop{\coldeux ##}\hfil}%
    &\hbox to #3{\hsize=#3\vtop{\coltrois ##\hfil\vskip\linestretch\relax}\hfil}\cr
}
\def\@endthreecolumnlist{\egroup\endgroup}

\newenvironment{threecolumnlist}[3]
  {\@threecolumnlist{#1}{#2}{#3}}
  {\@endthreecolumnlist}

%% ====================================================================
%% TABULATIONS PLAIN-TEX (\settabs / \+)
%% ====================================================================
%%
%% Macros issues de plain.tex pour les alignements avec \+
%% (voir TeXbook, chapitre 22).

\newif\ifus@ \newif\if@cr
\newbox\tabs \newbox\tabsyet \newbox\tabsdone

\def\cleartabs{\global\setbox\tabsyet\null \setbox\tabs\null}
\def\settabs{\setbox\tabs\null \futurelet\next\sett@b}
\let\+=\relax
\def\sett@b{%
  \ifx\next\+
    \def\nxt{\afterassignment\s@tt@b\let\nxt}%
  \else
    \let\nxt\s@tcols
  \fi
  \let\next\relax \nxt}
\def\s@tt@b{\let\nxt\relax \us@false\m@ketabbox}
\def\tabalign{\us@true\m@ketabbox}
\def\+{\tabalign}
\def\s@tcols#1\columns{%
  \count@#1\dimen@\hsize
  \loop\ifnum\count@>\z@ \@nother \repeat}
\def\@nother{%
  \dimen@ii\dimen@ \divide\dimen@ii\count@
  \setbox\tabs\hbox{\hbox to\dimen@ii{}\unhbox\tabs}%
  \advance\dimen@-\dimen@ii \advance\count@\m@ne}

\def\m@ketabbox{%
  \begingroup
  \global\setbox\tabsyet\copy\tabs
  \global\setbox\tabsdone\null
  \def\cr{\@crtrue\crcr\egroup\egroup
    \ifus@\unvbox\z@\lastbox\fi\endgroup
    \setbox\tabs\hbox{\unhbox\tabsyet\unhbox\tabsdone}}%
  \setbox\z@\vbox\bgroup\@crfalse
    \ialign\bgroup&\t@bbox##\t@bb@x\crcr}

\def\t@bbox{\setbox\z@\hbox\bgroup}
\def\t@bb@x{%
  \if@cr\egroup
  \else
    \hss\egroup
    \global\setbox\tabsyet\hbox{\unhbox\tabsyet
      \global\setbox\@ne\lastbox}%
    \ifvoid\@ne
      \global\setbox\@ne\hbox to\wd\z@{}%
    \else
      \setbox\z@\hbox to\wd\@ne{\unhbox\z@}%
    \fi
    \global\setbox\tabsdone\hbox{\box\@ne\unhbox\tabsdone}%
  \fi
  \box\z@}

%% Ligne horizontale pour délimiter du pseudo-code
\long\def\Hline{%
  \par\nobreak
  \vskip-.5\baselineskip\nobreak
  \vbox{\hrule width\textwidth height1pt}%
  \nobreak\vskip6pt\nobreak}

%% ====================================================================
%% COMPTEURS DE SECTIONNEMENT
%% ====================================================================

\let\c@part=\undefined
\let\c@chapter=\undefined
\let\c@section=\undefined
\let\c@subsection=\undefined
\let\c@subsubsection=\undefined
\let\c@paragraph=\undefined
\let\c@figure=\undefined
\let\c@table=\undefined

\newcounter{part}
\newcounter{chapter}
\newcounter{article}
\newcounter{section}[chapter]
\newcounter{subsection}[section]
\newcounter{subsubsection}[subsection]
\newcounter{paragraph}[subsubsection]

\renewcommand\thepart          {\arabic{part}}
\renewcommand\thechapter       {\arabic{chapter}}
\renewcommand\thesection       {\thechapter.\arabic{section}}
\renewcommand\thesubsection    {\thesection.\arabic{subsection}}
\renewcommand\thesubsubsection {\thesubsection.\arabic{subsubsection}}
\renewcommand\theparagraph     {\thesubsubsection.\arabic{paragraph}}

\setcounter{secnumdepth}{3}

%% ====================================================================
%% PARTIES
%% ====================================================================

\def\raggedcenter{%
  \leftskip=0pt plus4em \rightskip=\leftskip
  \parfillskip=0pt \spaceskip=.3333em \xspaceskip=.5em
  \pretolerance=9999 \tolerance=9999 \parindent=0pt
  \hyphenpenalty=9999 \exhyphenpenalty=9999}

\def\part{\clearpage \thispagestyle{empty}%
  \null\vfil \markboth{}{}\secdef\@part\@spart}

\def\@part[#1]#2{%
  \ifnum\c@secnumdepth >-2\relax
    \refstepcounter{part}%
    \addcontentsline{toc}{part}{\parttocentry
      \protect\enspace\protect\noindent#1}%
  \else
    \addcontentsline{toc}{part}{#1}%
  \fi
  \begingroup\centering
  \ifnum\c@secnumdepth >-2\relax
    {\fontsize{\@xviipt}{22}\bfseries
      \partname\ \thepart} \vskip 20\p@
  \fi
  \fontsize{\@xxpt}{25}\bfseries
    #1\vfil\vfil\endgroup \newpage\thispagestyle{empty}%
}

\def\@spart#1{%
  \addcontentsline{toc}{part}{\protect\noindent#1}%
  \begingroup\centering
  \fontsize{\@xxpt}{25}\bfseries
    #1\vfil\vfil\endgroup \newpage\thispagestyle{empty}%
}

\def\partrunhead#1#2#3{%
  \@ifnotempty{#2}{\uppercase{#1 #2}\@ifnotempty{#3}{. }}%
  \def\@tempa{#3}%
  \ifx\@empty\@tempa\else\uppercasenonmath\@tempa\@tempa\fi}
\let\chapterrunhead\partrunhead
\let\sectionrunhead\partrunhead

%% ====================================================================
%% ARTICLES (STRUCTURE EN ARTICLES/CHAPITRES)
%% ====================================================================

\def\article{%
  \ifpagetitreart@
    \expandafter\article@plus@pagetitre
  \else
    \expandafter\article@moins@pagetitre
  \fi
}

\def\article@plus@pagetitre{%
  \dms@defmaketitle
  \def\dms@defmaketitle{%  La prochaine fois, on ne redéfinit pas \maketitle
    \def\article@titre{}%
    \def\@dedicace{}%
    \def\@auteurs{}%
    \def\@adresses{\debut@adresses}%
    \gdef\dms@adressenum{1}%
    \def\auteur####1{%
      \let\@et\dms@et
      \def\@auteurs{####1\dms@adressenote}%
      \def\auteur########1{%
        \expandafter\def\expandafter\@auteurs\expandafter{%
          \expandafter\begingroup\expandafter\let\expandafter\@et\expandafter,\@auteurs\endgroup
          \@et\ ########1\dms@adressenote}}}%
    \let\author=\auteur
  }%
  \cleardoublepage
  \thispagestyle{empty}
  \pagestyle{headings}
  \global\@topnum=\z@
  \@afterindentfalse
  \def\@toclevel{0}%
  \secdef\dms@article\dms@sarticle
}

\let\finarticle\relax

\def\preparticle{%
  \def\finarticle{%
    \let\finarticle\relax
  }%
  \c@section=0
  \c@subsection=0
  \c@subsubsection=0
  \c@paragraph=0
}

\def\dms@article[#1]#2{%
  \titre{#2}%
  \preparticle
  \ifarticleenchapitre
    \refstepcounter{chapter}%
    \advance\c@article by 1
  \else
    \refstepcounter{article}%
    \refstepcounter{chapter}%
  \fi
  \def\temp{#1}%
  \ifx\temp\empty
    \ifarticleenchapitre
      \let\@secnumber\thechapter
      \@tocwriteb\tocchapter{chapter}{#2}%
    \else
      \let\@secnumber\thechapter
      \@tocwriteb\tocchapter{chapter}{\articletocentry\ \dms@articlename. #1}%
    \fi
  \else
    \ifarticleenchapitre
      \let\@secnumber\thechapter
      \@tocwriteb\tocchapter{chapter}{#1}%
    \else
      \let\@secnumber\thechapter
      \@tocwriteb\tocchapter{chapter}{\articletocentry\ \dms@articlename. #1}%
    \fi
  \fi
  \dms@makearticlehead{#2}%
}

\def\dms@sarticle#1{%
  \let\@secnumber\@empty
  \titre{#1}%
  \ifarticleenchapitre
    \@tocwriteb\tocchapter{chapter}{#1}%
  \else
    \@tocwriteb\tocchapter{chapter}{\articletocentry\ \dms@articlename. #1}%
  \fi
  \dms@makearticlehead{#1}%
}

\let\@revue\empty
\let\@revueop\empty
\let\@contributions\empty
\let\@adress\empty

\def\revue{\futurelet\next\revue@switch}
\def\revue@switch{%
  \ifx\next[\expandafter\revue@op\else\expandafter\revue@sansop\fi}
\def\revue@op[#1]#2{\gdef\@revueop{#1}\gdef\@revue{#2}}
\def\revue@sansop#1{\global\let\@revueop\empty\gdef\@revue{#1}}
\let\journal=\revue

\def\contributions{\futurelet\next\contrib@switch}
\def\contrib@switch{%
  \ifx\next[\expandafter\contrib@op\else\expandafter\contrib@sansop\fi}
\long\def\contrib@op[#1]#2{%
  \long\gdef\contrib@preambule{{#1}}%
  \long\gdef\@contributions{{#2}}}
\long\def\contrib@sansop#1{%
  \long\gdef\contrib@preambule{\contribmsg}%
  \long\gdef\@contributions{{#1}}}
\let\contribution=\contributions

%% En-tête d'article (titre, numéro, auteurs, revue)
\def\dms@makearticlehead#1{%
  \bgroup
    \bfseries
    \ifarticleenchapitre
      \vbox{\LARGE\noindent\chaptername\ \the\c@chapter\strut}%
    \else
      \do\dms@parname
      \vbox{\LARGE\noindent\articletocentry\ \dms@articlename.\strut}%
    \fi
    \par\vfil
    \normalfont\bfseries\selectfont
    \vbox{\raggedcenter\strut #1\par}%
    \par\vfil
    \fontsize{17.28pt}{19pt}\mdseries\rmfamily\upshape\selectfont
    \vbox{\centering\authors\par}%
    \par\vfil
    \ifx\@empty\@revue
      \dms@erreur\revue
    \else
      \vbox{\centering
        \ifx\@revueop\empty \revuemsg\revuemsg
        \else\@revueop\fi
        \@revue\par}%
    \fi
    \par
    \cleardoublepage
  \egroup
}

\newif\ifarticleenchapitre
\articleenchapitrefalse

\def\articleenchapitre{\placerfigettab\articleenchapitretrue}
\def\placerfigettab{%
  \@addtoreset{figure}{chapter}%
  \@addtoreset{table}{chapter}%
}
\let\makearticleschapters\articleenchapitre
\let\articlesenchapitres\articleenchapitre
\let\makearticlechapter\articleenchapitre

%% ====================================================================
%% ARTICLES SANS PAGE DE TITRE SÉPARÉE (\article@moins@pagetitre)
%% ====================================================================

\ifpagetitreart@\else
\def\dms@defmakesmalltitle{%
  \dms@prepmaketitle
  \def\makesmalltitle{%
    \@topnum\z@
    \bgroup
      \bfseries
      \ifarticleenchapitre
        \vbox{\LARGE\noindent\chaptername\ \the\c@chapter\strut}%
      \else
        \normalfont\LARGE\bfseries\centering
        \leavevmode \hskip-\leftskip
        \rlap{\vbox to\z@{\vss
          \leftline{\bfseries\LARGE\selectfont
            \expandafter{\chaptername}\enspace\thechapter\hskip1em
            \articletocentry\ \dms@articlename}
          \vskip 1pt}}%
        \hskip\leftskip
        \vskip 0pt
        \vbox{\hrule width \hsize height .1mm}%
        \vskip 9pt
      \fi
    \egroup
    \hrule width0pt height32pt depth0pt
    \vbox{%                    % Titre
      \normalfont\LARGE\bfseries\selectfont
      \vbox{\raggedcenter\strut\article@titre\par}%
    }%
    \vskip1cm
    \vbox{%                    % Liste des auteurs
      \begingroup
        \setbox0=\hbox{\@auteurs}%
        \ifdim\wd0>.7\textwidth
          \aftergroup\raggedcenter
        \else
          \aftergroup\centering
        \fi
      \endgroup
      \dms@parname\par\vskip9mm
      \restorebaselineskip
      \gdef\dms@adressenum{1}%
      \@auteurs
      \gdef\dms@adressenum{1}%
    }%
    \vskip1.5em
    \vbox{%                    % Tableau d'adresses
      \restorebaselineskip
      \@adresses
      \egroup % ferme le \halign commencé dans \@adresses
    }%
    \ifx\@dedicace\@empty\else
      \vskip1em plus .5em minus .5em
      \vbox{\smaller\itshape\centering\@dedicace\par}%
    \fi
    \vskip2cm
    \noindent
    \ifx\@revueop\empty
      \revuemsg
    \else
      \ifx\@revueop\revuenodefault
        \message{Rappelez vous de ........}%
      \else
        \@revueop
      \fi
    \fi
    \ifx\@revue\empty
      \dms@erreur\revue
    \else
      \ifx\@revue\revuenodefault
        \message{Rappelez vous de ........}%
      \else
        \@revue.%
      \fi
    \fi
    \vskip2cm
    \expandafter\ifx\csname contrib@preambule\endcsname\relax\else
      \noindent\bgroup\contrib@preambule\egroup
    \fi
    \csname @contributions\endcsname
    \vskip1.5em plus .5em minus .5em
  }%
  \let\maketitle=\makesmalltitle
}
\fi

\def\article@moins@pagetitre{%
  \dms@defmakesmalltitle
  \def\dms@defmakesmalltitle{%
    \def\article@titre{}%
    \def\@dedicace{}%
    \def\@auteurs{}%
    \def\@adresses{\debut@adresses}%
    \gdef\dms@adressenum{1}%
    \def\auteur####1{%
      \let\@et\dms@et
      \def\@auteurs{####1\dms@adressenote}%
      \def\auteur########1{%
        \expandafter\def\expandafter\@auteurs\expandafter{%
          \expandafter\begingroup\expandafter\let\expandafter\@et\expandafter,\@auteurs\endgroup
          \@et\ ########1\dms@adressenote}}}%
    \let\author=\auteur
  }%
  \cleardoublepage
  \thispagestyle{empty}
  \pagestyle{headings}
  \global\@topnum=\z@
  \@afterindentfalse
  \def\@toclevel{0}%
  \def\dms@makearticlehead##1{\relax}%
  \secdef\dms@article\dms@sarticle
}

%% ====================================================================
%% PRÉPARATION DU MAKETITLE D'ARTICLE
%% ====================================================================

\def\dms@prepmaketitle{%
  \def\titre##1{\gdef\article@titre{##1}}%
  \let\title\titre
  \def\@dedicace{}%
  \def\dedicace##1{\gdef\@dedicace{##1}}%
  \def\@auteurs{}%
  \gdef\dms@adressenum{1}%
  \def\dms@adressenote{$^\dms@adressenum$}%
  \def\@adresses{\debut@adresses}%
  \def\auteur##1{%
    \let\@et\dms@et
    \def\@auteurs{##1\dms@adressenote}%
    \def\auteur####1{%
      \expandafter\def\expandafter\@auteurs\expandafter{%
        \expandafter\begingroup\expandafter\let\expandafter\@et\expandafter,\@auteurs\endgroup
        \@et\ ####1\dms@adressenote}}}%
  \let\author\auteur
  \def\dms@adresseincrement{%
    \count255=\dms@adressenum
    \advance\count255 by 1
    \global\edef\dms@adressenum{\the\count255}}%
  \def\debut@adresses{%
    \halign to\textwidth\bgroup
      \hbox to 1cm{\hfil{####}\hfil} & \hbox{\vtop{\noindent ####}}\cr}%
  \def\adresse##1{%
    \expandafter\def\expandafter\@auteurs\expandafter{%
      \@auteurs\dms@adresseincrement}%
    \expandafter\def\expandafter\@adresses\expandafter{\@adresses
      (\dms@adressenote\dms@adresseincrement) & ##1\cr\noalign{\vskip5pt}}}%
  \let\address\adresse
  %% Environnements de résumés d'article
  \def\abstractskip{\vskip2em plus 1em minus 1em\relax\penalty-5000}%
  \newenvironment{abstract*}{%
    \ifvmode\removelastskip\abstractskip\else\par\abstractskip\fi
    \vbox\bgroup\smaller\smaller\narrower\narrower
      \@anglais
      \noindent{\expandafter\larger\expandafter\scshape\abstractname.}\ \ignorespaces
  }{\egroup}%
  \renewenvironment{abstract}[1]{%
    \def\@arg{##1}\begin{abstract*}%
  }{\par\nobreak\noindent{\bfseries\keywords:} \@arg\end{abstract*}}%
  \newenvironment{resume*}{%
    \ifvmode\removelastskip\abstractskip\else\par\abstractskip\fi
    \vbox\bgroup\smaller\smaller\narrower\narrower
      \@francais
      \noindent{\expandafter\larger\expandafter\scshape\abstractname.}\ \ignorespaces
  }{\egroup}%
  \newenvironment{resume}[1]{%
    \def\@arg{##1}\begin{resume*}%
  }{\par\nobreak\noindent{\bfseries\keywords~:} \@arg\end{resume*}}%
}

\def\dms@defmaketitle{%
  \dms@prepmaketitle
  \def\maketitle{%
    \@topnum\z@
    \hrule width0pt height32pt depth0pt
    \vbox{%
      \bfseries\Large\raggedcenter
      \article@titre\par
    }%
    \vskip1cm
    \vbox{%
      \begingroup
        \setbox0=\hbox{\@auteurs}%
        \ifdim\wd0>.7\textwidth
          \aftergroup\raggedcenter
        \else
          \aftergroup\centering
        \fi
      \endgroup
      par\par\vskip9mm
      \restorebaselineskip
      \gdef\dms@adressenum{1}%
      \@auteurs
      \gdef\dms@adressenum{1}%
    }%
    \vskip1.5em
    \vbox{%
      \restorebaselineskip
      \@adresses
      \egroup
    }%
    \ifx\@dedicace\@empty\else
      \vskip1em plus .5em minus .5em
      \vbox{\smaller\itshape\centering\@dedicace\par}%
    \fi
    \vskip2cm
    \noindent
    \ifx\@revueop\empty
      \revuemsg
    \else
      \ifx\@revueop\revuenodefault
        \message{Rappelez vous de ........}%
      \else
        \@revueop
      \fi
    \fi
    \ifx\@revue\empty
      \dms@erreur\revue
    \else
      \ifx\@revue\revuenodefault
        \message{Rappelez vous de ........}%
      \else
        \@revue.%
      \fi
    \fi
    \vskip2cm
    \expandafter\ifx\csname contrib@preambule\endcsname\relax\else
      \noindent\bgroup\contrib@preambule\egroup
    \fi
    \csname @contributions\endcsname
    \vskip1.5em plus .5em minus .5em
    \def\abstractskip{\vskip2em plus 1em minus 1em\relax\penalty-5000}%
  }%
}

%% ====================================================================
%% ÉTIQUETTE D'ARTICLE (\labelart)
%% ====================================================================

\def\labelart#1{%
  \advance\c@article by -1
  \refstepcounter{article}%
  \label{#1}%
  \advance\c@chapter by -1
  \refstepcounter{chapter}%
}

%% ====================================================================
%% COMMANDES DE SECTIONNEMENT
%% ====================================================================

\def\section{%
  \@startsection{section}{1}\z@
    {.7\linespacing\@plus\linespacing}
    {.5\linespacing}
    {\Large\bfseries}%
}

\def\subsection{%
  \@startsection{subsection}{2}\z@
    {6\p@\@plus2\p@}
    {1em}%
    {\large\bfseries}%
}

\def\subsubsection{%
  \@startsection{subsubsection}{3}\z@
    {6\p@\@plus2\p@}
    {-1ex}%
    {\bfseries}%
}

\def\paragraph{%
  \@startsection{paragraph}{4}\z@
    \z@
    {-\fontdimen2\font}%
    {\normalfont\global\advance\c@paragraph by 1}%
}

\def\subparagraph{%
  \@startsection{subparagraph}{5}\z@
    \z@
    {-\fontdimen2\font}%
    \normalfont
}

%% ====================================================================
%% ANNEXES
%% ====================================================================

\def\appendix{\par
  \c@chapter\z@ \c@section\z@
  \polyglotlet\dmschaptername\appendixname
  \polyglotlet\chaptername\appendixname
  \def\thechapter{\@Alph\c@chapter}%
  \AppendixPageNumber}

\def\AppendixPageNumber{%
  \def\chapter{%
    \finarticle
    \clearpage
    \thispagestyle{empty}%
    \def\thepage{\arabic{page}}%
    \global\@topnum\z@
    \@afterindentfalse \secdef\@chapter\@schapter
  }%
}

\def\NoChapterPageNumber{%
  \def\chapter{%
    \finarticle
    \clearpage
    \thispagestyle{empty}\pagestyle{headings}%
    \global\@topnum=\z@
    \@afterindentfalse
    \secdef\@chapter\@schapter
  }%
}

\def\chapter{%
  \finarticle
  \clearpage
  \thispagestyle{firstheadings}\pagestyle{headings}%
  \global\@topnum=\z@
  \@afterindentfalse
  \secdef\@chapter\@schapter
}

\def\@chapter[#1]#2{%
  \refstepcounter{chapter}%
  \def\next{#1}%
  \ifnum\c@secnumdepth<\z@
    \let\@secnumber\@empty
  \else
    \let\@secnumber\thechapter
  \fi
  \typeout{\chaptername\space\@secnumber}%
  \def\@toclevel{0}%
  \ifx\dmschaptername\appendixname
    \@tocwriteb\tocappendix{chapter}{#2}%
  \else
    \ifx\next\empty
      \@tocwriteb\tocchapter{chapter}{#2}%
    \else
      \@tocwriteb\tocchapter{chapter}{#1}%
    \fi
  \fi
  \chaptermark{#1}%
  \addtocontents{lof}{\protect\addvspace{10\p@}}%
  \addtocontents{lot}{\protect\addvspace{10\p@}}%
  \@makechapterhead{#2}\@afterheading}

\def\@schapter#1{%
  \typeout{#1}%
  \let\@secnumber\@empty
  \def\@toclevel{0}%
  \chaptermark{#1}%
  \addtocontents{lof}{\protect\addvspace{10\p@}}%
  \addtocontents{lot}{\protect\addvspace{10\p@}}%
  \@makeschapterhead{#1}\@afterheading}

%% En-tête de chapitre numéroté
\def\@makechapterhead#1{%
  \begingroup
    \normalfont\LARGE\bfseries\centering
    #1\par
    \vskip11pt
  \endgroup
}

%% En-tête de chapitre non numéroté (table des matières, résumé, etc.)
\def\@makeschapterhead#1{%
  \begingroup
    \centering
    \Large\bfseries
    #1\par
    \vskip11pt
  \endgroup
}

%% Masque le titre du plan dans le PDF; il reste visible en HTML.
\def\dms@plantitle{Plan}
\let\dms@originalmakeschapterhead\@makeschapterhead
\def\@makeschapterhead#1{%
  \def\dms@currentchaptertitle{#1}%
  \ifx\dms@currentchaptertitle\dms@plantitle
  \else
    \dms@originalmakeschapterhead{#1}%
  \fi
}

\setcounter{tocdepth}{3}

%% ====================================================================
%% COMPATIBILITÉ AVEC BABEL (french/english)
%% ====================================================================

\AtBeginDocument{%
  \ifx\ifFBunicode\undefined\else
    \def\frenchtablename{\tablenamefr}%
    \def\englishtablename{\tablenameen}%
    \def\francais{%
      \@francais
      \addtocontents{toc}{\protect\@francais}%
      \selectlanguage{french}%
    }%
  \fi
  \ifx\captionsenglish\undefined\else
    \def\frenchtablename{\tablenamefr}%
    \def\englishtablename{\tablenameen}%
    \def\anglais{%
      \@anglais
      \addtocontents{toc}{\protect\@anglais}%
      \selectlanguage{english}%
    }%
  \fi
  \ifx\dmschaptername\dmschapternameen
    \@anglais
  \else
    \@francais
  \fi
  \edef\chaptername{%
    \ifx\dmschaptername\undefined Chapitre\else\dmschaptername\fi}%
  \edef\contentsname{%
    \ifx\dmscontentsname\undefined Table des mati\noexpand\`ere\else\dmscontentsname\fi}%
  \edef\listfigurename{%
    \ifx\dmslistfigurename\undefined Table des figures\else\dmslistfigurename\fi}%
  \edef\listtablename{%
    \ifx\dmslisttablename\undefined Table des tableaux\else\dmslisttablename\fi}%
  \ifentetedynamique \entetedynamique\fi
}

%% ====================================================================
%% TABLE DES MATIÈRES
%% ====================================================================

\def\@dottedtocline#1#2#3#4#5#6#7{\relax
  \ifnum #1>\c@tocdepth
  \else
    \par \addpenalty\@secpenalty\addvspace{#2}%
    \begingroup \hyphenpenalty\@M
    \@ifempty{#4}{%
      \@tempdima\csname r@tocindent\number#1\endcsname\relax
    }{%
      \@tempdima#4\relax
    }%
    \parindent\z@ \leftskip#3\relax \advance\leftskip\@tempdima\relax
    \rightskip\@pnumwidth plus1em \parfillskip-\@pnumwidth
    #5\leavevmode\hskip-\@tempdima #6\relax
    \dotfill\hbox to\@pnumwidth{\@tocpagenum{#7}}\par
    \nobreak
    \endgroup
  \fi}

\def\@tocwriteb#1#2#3{%
  \begingroup
    \def\@dottedtocline##1##2##3##4##5##6{%
      \ifnum##1>\c@tocdepth
      \else
        \sbox\z@{##5\let\indentlabel\@tochangmeasure##6}%
      \fi}%
    \csname l@#2\endcsname{#1{\csname#2name\endcsname}{\@secnumber}{}}%
  \endgroup
  \addcontentsline{toc}{#2}%
    {\protect#1{\csname#2name\endcsname}{\@secnumber}{#3}}}

\def\l@section{\@dottedtocline{1}{\medskipamount}{1.5em}{}{}}
\renewcommand{\tocsection}[3]{%
  \indentlabel{\@ifnotempty{#2}{\ignorespaces#1 #2.\quad}}#3}
\def\l@subsection{\@dottedtocline{2}{0pt}{2pc}{5pc}{}}
\let\tocsubsection\tocsection
\def\l@subsubsection{\@dottedtocline{3}{0pt}{3pc}{7pc}{}}
\let\tocsubsubsection\tocsection
\def\l@chapter{\@dottedtocline{0}{8pt plus1pt}{0pt}{}{\bfseries}}
\def\tocchapter#1#2#3{%
  \indentlabel{\@ifnotempty{#2}{\ignorespaces#2.\quad}}#3}
\let\tocappendix\tocsection
\def\l@part{\@dottedtocline{0}{8pt plus1pt}{0pt}{}{\bfseries}}
\let\tocpart\tocsection
\def\l@paragraph{\@dottedtocline{4}{8pt plus1pt}{0pt}{}{\bfseries}}
\let\tocparagraph\tocsection
\def\l@subparagraph{\@dottedtocline{5}{8pt plus1pt}{0pt}{}{\bfseries}}
\let\tocsubparagraph\tocsection
\def\l@figure{\@dottedtocline{0}{3pt plus2pt}{0pt}{2.8em}{}}
\let\l@table=\l@figure

%% ====================================================================
%% COMMANDE \include ÉTENDUE (mémorisation du nom de fichier)
%% ====================================================================

\expandafter\def\expandafter\include\expandafter#\expandafter1\expandafter{%
  \expandafter\edef\expandafter\dms@inputfilename\expandafter{%
    \expandafter#\expandafter1\expandafter}%
  \include{#1}}

%% ====================================================================
%% BIBLIOGRAPHIE
%% ====================================================================

%% Bibliographie en mode section
\def\sectionbibliography#1{%
  \begingroup
    \let\chapter=\section
    \def\@bibtitlestyle{\section*{\protect\refname}}%
    \edef\jobname{\dms@inputfilename}%
    \bibliography{#1}%
  \endgroup
}

%% Bibliographie en mode chapitre
\def\chapterbibliography#1{%
  \begingroup
    \let\section=\chapter
    \def\@bibtitlestyle{\chapter*{\protect\refname}}%
    \edef\jobname{\dms@inputfilename}%
    \bibliography{#1}%
  \endgroup
}

%% ====================================================================
%% FLOTTANTS (FIGURES ET TABLEAUX)
%% ====================================================================

\@addtoreset{footnote}{chapter}

\setcounter{topnumber}{4}
\setcounter{bottomnumber}{4}
\setcounter{totalnumber}{4}
\setcounter{dbltopnumber}{4}
\renewcommand{\topfraction}{.97}
\renewcommand{\bottomfraction}{.97}
\renewcommand{\textfraction}{.03}
\renewcommand{\floatpagefraction}{.9}
\renewcommand{\dbltopfraction}{.97}
\renewcommand{\dblfloatpagefraction}{.9}

\setlength{\floatsep}{12pt plus 6pt minus 4pt}
\setlength{\textfloatsep}{15pt plus 8pt minus 5pt}
\setlength{\intextsep}{12pt plus 6pt minus 4pt}
\setlength{\dblfloatsep}{12pt plus 6pt minus 4pt}
\setlength{\dbltextfloatsep}{15pt plus 8pt minus 5pt}
\setlength{\@fptop}{0pt}
\setlength{\@fpsep}{8pt}
\setlength{\@fpbot}{0pt plus 1fil}
\setlength{\@dblfptop}{0pt}
\setlength{\@dblfpsep}{8pt}
\setlength{\@dblfpbot}{0pt plus 1fil}

%% --- Index ---
\def\theindex{%
  \@restonecoltrue\if@twocolumn\@restonecolfalse\fi
  \columnseprule\z@ \columnsep 35\p@
  \expandafter\chapter\expandafter*\expandafter{\indexname}%
  \thispagestyle{plain}%
  \let\item\@idxitem
  \parindent\z@ \parskip\z@\@plus.3\p@\relax
  \footnotesize}

%% --- Table des matières / Listes ---
\def\@starttoc#1#2{%
  \begingroup
    \let\secdef\@gobbletwo \chapter
    \let\@secnumber\@empty
    %% Les listes préliminaires (table des matières, figures, tableaux)
    %% ne s'ajoutent pas elles-mêmes à la table des matières.
    \typeout{#2}%
    \expandafter\chaptermark\expandafter{#2}%
    \expandafter\@makeschapterhead\expandafter{#2}%
    \@afterheading
    \makeatletter
    \@input{\jobname.#1}%
    \if@filesw
      \expandafter\newwrite\csname tf@#1\endcsname
      \immediate\expandafter\openout\csname tf@#1\endcsname \jobname.#1\relax
    \fi
    \global\@nobreakfalse \endgroup
    \newpage
}

%% --- Figures ---
\ifphd@
  \newcounter{figure}
  \def\thefigure{\arabic{figure}}
  \AtBeginDocument{\ifarticleenchapitre\else\def\thefigure{\arabic{figure}}\fi}
\else
  \newcounter{figure}[chapter]
\fi

\def\captionheadfont@{\scshape}
\def\captionfont{\normalfont}
\def\captionseparator{}
\def\captionfont@{\normalfont}
\def\ftype@figure{1}
\def\ext@figure{lof}
\def\fnum@figure{\figurename~\thefigure}
\def\figurename{Fig.}
\def\figure{\@float{figure}}
\def\endfigure{\end@float}

%% --- Tableaux ---
\ifphd@
  \newcounter{table}
  \AtBeginDocument{\ifarticleenchapitre\else\def\thetable{\arabic{table}}\fi}
  \def\fnum@table{\tablename\ \thetable}
\else
  \newcounter{table}[chapter]
\fi

\def\ftype@table{2}
\def\ext@table{lot}
\def\thetable{\arabic{table}}
\def\tablename{Tab.}
\def\table{\@float{table}}
\def\endtable{\end@float}

%% ====================================================================
%% ENVIRONNEMENTS DE PREUVE
%% ====================================================================

\renewenvironment{proof}[1][\proofname]{%
  \par\normalfont\noindent
  \topsep6\p@\@plus6\p@
  \trivlist\itemindent0pt
  \item[\hskip\labelsep\itshape#1\@addpunct{.}]%
  \ignorespaces
}{\qed\endtrivlist}

\newenvironment{demo}[1][\proofname]{%
  \par\normalfont\noindent
  \trivlist\itemindent0pt
  \item[\hskip\labelsep\itshape#1\@addpunct{.}]%
  \ignorespaces
}{\qed\endtrivlist}

\ifnobabel@
  \def\proofname{Proof}
  \def\parttocentry{\partname\ \thepart.}
\fi

%% ====================================================================
%% STYLES DE THÉORÈMES
%% ====================================================================

\def\th@plain{%
  \let\thm@indent\noindent
  \thm@headfont{\bfseries}%
  \thm@headpunct{.}%
  \thm@preskip=10\lineskip
  \thm@postskip=\thm@preskip
  \itshape
}

\def\th@definition{%
  \let\thm@indent\noindent
  \thm@headfont{\bfseries}%
  \thm@preskip 10\lineskip
  \thm@postskip\thm@preskip
  \normalfont
}

\def\th@remark{%
  \thm@headfont{\itshape}%
  \normalfont
  \thm@preskip 10\lineskip \topsep \divide\thm@preskip\tw@
  \thm@postskip\thm@preskip
}

%% ====================================================================
%% GESTION DES ERREURS
%% ====================================================================

\def\dms@erreur#1{%
  \PackageError{dms}{%
    Vous devez remplir le champ \string#1 avant d'appeler \string\maketitle
  }{%
    Assurez de remplir tous les champs obligatoires d'une page titre,
    dont \auteur, \titre, \sujet et, dans le cas d'un article, \revue.
    Si vous desirez en laisser un vide, vous pouvez faire par exemple
    \revue{\relax}.%
  }}

\endinput
%%
%% End of file `dms.cls'.
