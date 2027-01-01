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


#ifndef DIALOGCONFIG_H
#define DIALOGCONFIG_H

#include <QDialog>

namespace Ui {
class DialogConfig;
}

class DialogConfig : public QDialog
{
    Q_OBJECT

public:
    explicit DialogConfig(QWidget *parent = nullptr);
    ~DialogConfig();

private slots:
    void on_buttonBox_accepted();
    void on_checkBox_netRigctl_toggled(bool checked);
    void on_comboBox_rigModel_currentIndexChanged(int index);
    void on_comboBox_comPort_currentIndexChanged(int index);

    void on_checkBox_rigModelSort_toggled(bool checked);

private:
    Ui::DialogConfig *ui;
    int findRigModel(QString rigModel);  //Find hamlib rig model from the rig selected in the comboBox_rigModel
    void setComboBoxRigModel(const QString &rigListPath, int sort);  //Populate the comboBox_rigModel (sort 0 = by hamlib number, 1 = alphabetically)
    void selectComboBoxRigModel(int rigModel);
    void setDialogSerialConfig(int dataBits, int parity, int stopBits, int handshake);    //Set the serial port configuration on the dialog
    void setRigSerialConfigFromDialog();    //Set the rigConf serial config from dialog serial settings
};

#endif // DIALOGCONFIG_H
