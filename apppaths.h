/**
 ** This file is part of the CatRadio project.
 ** Copyright 2022-2027 Gianfranco Sordetti IZ8EWD <iz8ewd@pianetaradio.it>.
 **
 ** This program is free software: you can redistribute it and/or modify
 ** it under the terms of the GNU General Public License as published by
 ** the Free Software Foundation, either version 3 of the License, or
 ** (at your option) any later version.
 **
 ** This program is distributed in the hope that it will be useful,
 ** but WITHOUT ANY WARRANTY; without even the implied warranty of
 ** MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 ** GNU General Public License for more details.
 **
 ** You should have received a copy of the GNU General Public License
 ** along with this program.  If not, see <http://www.gnu.org/licenses/>.
 **/


#ifndef APPPATHS_H
#define APPPATHS_H

#include <QCoreApplication>
#include <QDir>
#include <QStandardPaths>
#include <QString>


namespace AppPaths {

inline QString filePath(QStandardPaths::StandardLocation location, const QString &fileName)
{
#ifdef Q_OS_WIN
    Q_UNUSED(location);  //Windows: same folder of the exe
    const QDir dir(QCoreApplication::applicationDirPath());
#else
    const QDir dir(QStandardPaths::writableLocation(location)); //Linux: use XDG standard
    dir.mkpath(QStringLiteral("."));   // creates the folder if not exist
#endif
    return dir.filePath(fileName);
}

inline QString config(const QString &fileName)
{
    return filePath(QStandardPaths::AppConfigLocation, fileName);
}

inline QString data(const QString &fileName)
{
    return filePath(QStandardPaths::AppLocalDataLocation, fileName);
}

inline QString documents(const QString &fileName = QString())   //Document path for Windows and Linux
{
    const QString path = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    if (fileName.isEmpty())
        return path;
    return QDir(path).filePath(fileName);
}

} // namespace AppPaths

#endif // APPPATHS_H
