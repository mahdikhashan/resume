%-------------------------------------------------------------------------------
%                Identification
%-------------------------------------------------------------------------------

\ProvidesClass{resume_config}[2023 v1.0 resume_config]
\NeedsTeXFormat{LaTeX2e}

%-------------------------------------------------------------------------------
%                Class options
%-------------------------------------------------------------------------------

\LoadClass[11pt]{article} % adjust font size here

%-------------------------------------------------------------------------------
%                Packages
%-------------------------------------------------------------------------------

\RequirePackage{geometry}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{fontspec}
\RequirePackage{color}
\RequirePackage[english]{babel}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{multicol}
\RequirePackage{pifont}
\RequirePackage{fontawesome5}
\RequirePackage{fancyhdr}
\RequirePackage[usenames,dvipsnames]{xcolor}
\RequirePackage{etoolbox,refcount}
\RequirePackage{calc}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{etoolbox}
\RequirePackage{setspace}
\RequirePackage{lipsum}
\RequirePackage{xparse}
\RequirePackage{relsize}
\usepackage{graphicx}

% \setmainfont{TeX Gyre Heros} % adjust font style here
\setmainfont{Liberation Sans} % adjust font style here

% Additional fonts can be found at the following URL: https://www.draketo.de/anderes/latex-fonts.html#org9f59ea3

%-------------------------------------------------------------------------------
%                Formatting
%-------------------------------------------------------------------------------

\setlength{\tabcolsep}{0in}

\pagenumbering{gobble}
\pagestyle{empty}

\raggedbottom
\raggedright

\geometry{
    paper=letterpaper, % Paper size, change to letterpaper for US letter size
    top=0.5in, % Top margin
    bottom=0.5in, % Bottom margin
    left=0.5in, % Left margin
    right=0.5in, % Right margin
    headheight=0.75cm, % Header height
    footskip=1cm, % Space from the bottom margin to the baseline of the footer
    headsep=0.5cm % Space from the top margin to the baseline of the header
% showframe, % Uncomment to show how the type block is set on the page
}

% section title format
\titleformat{\section}%
    {\vspace{0pt}\scshape\raggedright\large\bfseries}% format
    {}% label
    {0em}% space between label and title
    {}% before code
    [\color{black}\titlerule\vspace{-5pt}]% after code

%-------------------------------------------------------------------------------
%                Custom Commands
%-------------------------------------------------------------------------------

\newcommand*{\CustomBullet}{%
    \hspace{0.1em}%
    \raisebox{-0.1em}{\scalebox{1.5}{$\cdot$}}%
    \hspace{0.5em}%
}

\NewDocumentCommand{\Header}{m m m m m m o o}{
    \fancyhf{}
    \begin{center}
        {\Huge\textbf{#1}}\\[6pt]
        #4
        \IfValueT{#8}{\quad\CustomBullet\quad #8}\\[4pt]
        \faLinkedin\ \href{https://linkedin.com/in/#5}{#5}
        \IfValueT{#7}{\quad\CustomBullet\quad \faGraduationCap\ \href{#7}{Google Scholar}}
        \quad\CustomBullet\quad \faGithub\ \href{https://github.com/#6}{#6}\\[6pt]
        #2 \CustomBullet #3\\[4pt]
    \end{center}
    \vspace{-15pt}
}

\newcommand{\WorkExperience}[4]{
    \noindent
    \begin{tabular*}{\textwidth}{@{}l @{\extracolsep{\fill}} r}
        \textbf{#1}, #2 & \textit{#3} \\
    \end{tabular*}
    
    \ifblank{#4}{}{
    \begin{itemize}[noitemsep, topsep=0pt, leftmargin=1em]
        #4
    \end{itemize}}
}

\newcommand{\Project}[2]{
    \noindent
    \textbf{#1}

    \ifblank{#2}{}{
        \begin{itemize}[noitemsep, topsep=0pt, leftmargin=1em]
            \item #2
        \end{itemize}
    }
}

\newcommand{\ProjectEntry}[3]{
    \noindent
    \begin{tabular*}{\textwidth}{@{}l @{\extracolsep{\fill}} r}
        \textbf{#1} & \textit{#2} \\
    \end{tabular*}

    \begin{itemize}[noitemsep, topsep=0pt, leftmargin=1em]
        #3
    \end{itemize}
}

\newcommand{\WorkExperienceSplit}[4]{
    \noindent
    \begin{tabular*}{\textwidth}{@{}l @{\extracolsep{\fill}} r}
        \textbf{#1} & \textit{#3} \\
        #2 & \\
    \end{tabular*}
    
    \ifblank{#4}{}{
    \begin{itemize}[noitemsep, topsep=0pt, leftmargin=1em]
        #4
    \end{itemize}}
}

\newcommand{\Certification}[3]{
    \noindent
    \textbf{#1} $|$ {#2}\hfill \textit{#3}\\
}

\newcommand{\EducationExperience}[4]{
    \noindent
    \begin{tabular*}{\textwidth}{@{}l @{\extracolsep{\fill}} r}
        \textbf{#1} & \textit{#3} \\
        #2 & #4 \\
    \end{tabular*}
}

\newcommand{\SkillItem}[2]{\item \textbf{#1}{#2}}

\newcommand{\SkillList}[1]{
    \begin{itemize}[label={}, itemsep=-0.2em, leftmargin=0em]
                #1
        \end{itemize}
}