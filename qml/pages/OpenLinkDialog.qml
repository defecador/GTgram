/*
    Copyright (C) 2026 Guillermo Torres

    This file is part of GTgram.

    GTgram is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    GTgram is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with GTgram. If not, see <http://www.gnu.org/licenses/>.
*/
import QtQuick 2.6
import Sailfish.Silica 1.0
import "../js/functions.js" as Functions

// Shows where a link leads before leaving the app for it: text links and
// link buttons only show a label, which can say anything.
Dialog {
    id: openLinkDialog
    allowedOrientations: Orientation.All

    property string link

    Column {
        width: parent.width
        spacing: Theme.paddingLarge

        DialogHeader {
            title: qsTr("Open link?")
            acceptText: qsTr("Open")
        }

        Label {
            x: Theme.horizontalPageMargin
            width: parent.width - 2 * Theme.horizontalPageMargin
            wrapMode: Text.Wrap
            color: Theme.highlightColor
            text: qsTr("This link leads to:")
        }

        Label {
            x: Theme.horizontalPageMargin
            width: parent.width - 2 * Theme.horizontalPageMargin
            wrapMode: Text.WrapAnywhere
            textFormat: Text.PlainText
            color: Theme.primaryColor
            text: openLinkDialog.link
        }
    }

    // Only links that leave the app get here (see Functions.confirmOpenLink),
    // so opening one doesn't push a page on top of this dialog
    onAccepted: {
        Functions.handleLink(openLinkDialog.link);
    }
}
