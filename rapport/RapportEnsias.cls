\LoadClass[a4paper,12pt]{article} % Classe du document

%--------------------- Packages ------------------------

\RequirePackage[french]{babel}
\RequirePackage[utf8]{inputenc}
\RequirePackage[section]{placeins}
\RequirePackage[T1]{fontenc}
\RequirePackage{mathtools}
% \RequirePackage{siunitx}
\RequirePackage{float}
\RequirePackage{graphicx}
\RequirePackage[justification=centering]{caption}
\RequirePackage{subcaption}
\RequirePackage{wallpaper}
\RequirePackage{nomencl}
\RequirePackage{fancyhdr}
\RequirePackage{url}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[left=2.5cm,right=2.5cm,top=2cm,bottom=3.5cm]{geometry}
\RequirePackage{ragged2e}
\RequirePackage{tcolorbox}

%-------------------- Informations sur le rapport ----------------------

\newcommand{\UE}[1]{\renewcommand{\UE}{#1}}
\newcommand{\sujet}[1]{\renewcommand{\sujet}{#1}}
\newcommand{\titre}[1]{\renewcommand{\titre}{#1}}
\newcommand{\encadrant}[1]{\renewcommand{\encadrant}{#1}}
\newcommand{\eleves}[1]{\renewcommand{\eleves}{#1}}
% \newcommand{\jury}[1]{\renewcommand{\jury}{#1}}       % ← NOUVEAU
% \renewcommand{\jury}{}                                   % valeur par défaut vide
% \newcommand{\annee}[1]{\renewcommand{\annee}{#1}}     % ← NOUVEAU
% \renewcommand{\annee}{}                                  % valeur par défaut vide
\newcommand{\jurycontent}{}
\newcommand{\anneecontent}{}
\newcommand{\jury}[1]{\def\jurycontent{#1}}
\newcommand{\annee}[1]{\def\anneecontent{#1}}

\newcommand{\fairemarges} {
    \makenomenclature
    \pagestyle{fancy}
    \fancyheadoffset{1cm}
    \setlength{\headheight}{2cm}
    \lhead{\includegraphics[scale=0.1]{figures/ensias.png}}
    % \lhead{\oldincludegraphics[scale=0.1]{pics/ensias.png}}
    \rhead{}
    \cfoot{\thepage}
    \lfoot{}
    \rfoot{}
}

\newcommand{\fairepagedegarde} {
    \begin{titlepage}

    \ThisLRCornerWallPaper{1}{figures/background.png}
        \centering

        % ── Deux logos côte à côte ──
        \begin{minipage}{0.3\textwidth}
            \centering
            \oldincludegraphics[width=0.7\textwidth]{figures/ensias.png}
        \end{minipage}
        \hfill
        \hfill
        \begin{minipage}{0.3\textwidth}
            \centering
            \oldincludegraphics[width=0.7\textwidth]{figures/um5.png}
        \end{minipage}

        \vspace{1cm}
        {\scshape\LARGE École Nationale Supérieure d'Informatique et d'Analyse des Systèmes - Rabat - \par}
        \vspace{1cm}
        {\scshape\Large \sujet \par}   % ← plus de \UE ici, juste le sujet
        \vspace{1cm}
        \rule{\linewidth}{0.2mm} \\[0.4cm]
        {\huge\bfseries \titre \par}
        \rule{\linewidth}{0.2mm} \\[1.5cm]

        % ── Élèves (gauche) + Encadrant (droite) ──
        \begin{minipage}{0.45\textwidth}
            \begin{flushleft}\large
            % \emph{\textbf{Réalisé par :}}\\
            \emph{\textbf{Réalisé par :}}\\
            \eleves\\
            \end{flushleft}
        \end{minipage}
        \hfill
        \begin{minipage}{0.45\textwidth}
            \begin{flushright}\large
            \emph{\textbf{Encadré par :}}\\
            \encadrant\\
            \end{flushright}
        \end{minipage}

        \vspace{1cm}

        % ── Jury (centré) — affiché seulement si non vide ──
        % \ifx\jury\empty\else
            % \begin{center}\large
            % \emph{\textbf{Defended before the Jury Members:}}\\
            % \jury\\
            % \end{center}
            % \vspace{0.5cm}
        % \fi
% 
        % \vfill
        % {\large \annee \par}   % ← année universitaire en bas
        % \if\relax\detokenize\expandafter{\jurycontent}\relax
        % \else
            % \begin{center}\large
            % \emph{\textbf{Defended before the Jury Members:}}\\
            % \jurycontent\\
            % \end{center}
            % \vspace{0.5cm}
        % \fi

        \vfill
        {\large \anneecontent \par}

    \end{titlepage}
}

\newcommand{\tabledematieres} {
    \renewcommand{\contentsname}{}
    \begin{center}
        {\Huge \textbf{Table of Contents}}
        \vspace{0.5cm}
        \tableofcontents
    \end{center}
    \newpage
}

\newcommand{\insererfigure}[4] {
    \begin{figure}[ht]
        \centering
        \includegraphics[height=#2]{#1}
        \caption{#3}
        \label{fig: #4}
    \end{figure}
}
% 1. Section: Roman numerals (e.g., "I.", "II.")
% \renewcommand{\thesection}{\Roman{section}}

% 2. Subsection: Arabic numbers without section prefix (e.g., "1.", "2.")
\renewcommand{\thesubsection}{\arabic{subsection}}

% 3. Subsubsection: Prefixes the subsection number (e.g., "2.1.")
\renewcommand{\thesubsubsection}{\arabic{subsection}.\arabic{subsubsection}}
