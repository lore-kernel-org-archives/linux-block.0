Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795950860;
	b=eFghgwu/9J+Ad3cdR18dPeg1cxEwqgxJFeN4/oU1RAxgcrZ0mBEooWuuHHGmyEituAXP
	 uJ9IQawk9q1AKb54vSiGujDhuKNsJ/kVV6mQnLo7WMgtgDRv680mcHUWF++ZebpvlHgty
	 xifNpRRjNi7/B67zfMkV33UWomsS9ZtQaCHTNOu/RluVwMIJnaizTkCcPsY9j/jW7VAiH
	 l4v9X+LCj/An8ctBEDVW4zJaZyCZ9QPOr/BWPEk7Rke8fmyhOujtY7MAC9G4Td5FLH/qO
	 QvXxBpRLK+VZZbLoy0xTFgYD74MrwFtxtyZDbKge5TR/V0Z59S9ZA0GrSp1aHbWxJzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950860;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=p2oEP8o4L3lLRjTPjwyDRcJzedUrrzHcrMzINGbFBfs=;
	b=TfoiWxxE7mDqkIWK4pOrBK6eM3UkfkjYy/2t3PHI4/w6YKJk9ZitYrx/oT+jCG6dgm+y
	 Ou+QEPmV/0QvtvacEOdTH7KygLt4kZDOXRKULZ4MuqauTrF0HG10yjIWEZUE6rKsat4jA
	 AR0p3ny8T07l3rP9c/jCbDuFKYY9/qdUq6kJhrhaK72iPYoOTpnoUwZMDBl8NiEvJ1CNX
	 qrZ4KKEXm4wmTze1CHOjYVKoEP7uaeWOqvYTCNh/SDohqpYS1p3/yE59DMI3VEaCOBm7s
	 dtGxLqrUtXFurqVt+htej72oecdCO7QCp8uta3TlL1x7F8I7YYdJEzx4Et0LtPwet6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=vmb-tech.com;
	spf=pass smtp.mailfrom=vmb-tech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.142
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020142.outbound.protection.outlook.com [52.101.196.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F2D606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 11:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F2D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vmb-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vmb-tech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rkfsI+IvHjUlcO88YIhEKJcubnuAKgAJD/I/SZvjj2BU73XRFnXmtd1xsiH2YgO2U1kKEBF3BW749FIOuDh+7yredgc9GQXRUpJJKK8Y6zPDi/pmSCWZ+AHQhzRRiiOoEvxD43nUQxIaOvSE/FStG+sOw997pPq+DTkNqN7JfIVvgFxmQ6mCNTRpdQAf34TEICdoRdKeDyti4QsMz9/+IlFpvida/T/8M8sRKCu8O7x1WRXttiMuVqFxVG8cN+neUf8BMj2FMynMI8VeYUX3gk5/aiwJYE6jeYW89kEWQ5dBdhluD6T/sVexYbDk4Ij/CpY8ntyuFZ1HLXj6R7Gzpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=p2oEP8o4L3lLRjTPjwyDRcJzedUrrzHcrMzINGbFBfs=;
 b=MyM1p0aqtD7SknwhrV/9feZ+F1Msjc5UUppNBoE1pK74XfJ0+0lD5iaykjXxYWcP3LmTgCdPF+uWsz5rqqRdmnMoE8nAkYKoKOPgnricoL7ssUWe0TR9fndMBuurxU5xQPC7m+sXbVoiKQbIFo6O42MBvEjb1mQg56F1hOO23LHeWYDEeDJ6SV9ryMDBJB7oEWdsOTrWZL4UC7LHFJyl5YhsZweMgX9TGe+wv2Xej9HVblp/aIIz5mIvVxyGVwzgM0c4fr8s8pvXD23q3q2t1P4fZ7AmxoANINlc/3KYBN9CJ850mlxH+3NNve2rTOa29cjsHU6lx6p8RdPhYxVfJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmb-tech.com; dmarc=pass action=none header.from=vmb-tech.com;
 dkim=pass header.d=vmb-tech.com; arc=none
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:490::15)
 by LO9P123MB8415.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:45d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 11:14:16 +0000
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208]) by LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 11:14:16 +0000
From: Ville Baillie <ville@vmb-tech.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"bvanassche@acm.org" <bvanassche@acm.org>, Ville Baillie <ville@vmb-tech.com>
Subject: [PATCH v2] loop: retry short writes
Thread-Topic: [PATCH v2] loop: retry short writes
Thread-Index: AQHdf/LFrZjedyQ4H0Kw0+AL3tDWIQ==
Date: Sun, 29 Nov 2026 11:14:16 +0000
Message-ID: <20261129111351.2240027-1-ville@vmb-tech.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vmb-tech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOBP123MB8521:EE_|LO9P123MB8415:EE_
x-ms-office365-filtering-correlation-id: d0e2f407-fb6d-43ee-f45f-08df4e09e7f6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|7055299009|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003;
x-microsoft-antispam-message-info:
 okIXYb5mRVITu34zIINntf1yGwTOOcjnSsY24E7g/31eZtvQ4xtngUM2Qmq3bgDR6hWxPO0YeQ1Qd0FUpSXN0oYINn5PT/CUHTpwP7umt1tSAttIbK/mqJGtij2B9IL0oQu8BVHG2opIGx38ILE7YZDraLFe3DcuMbqlinu5TZ6zI7enKT1AeEBNMgF9xZU++qHQ9yWQrreO6n1Grd7PEnBQQyqrOaGglQyHSxLhhuDPafJ6yySrAqJ8h7p97dQ0VRUk3oPGx7verYu8rPKtC0gL7SsgbLNJ70zgWE44zYxqve7LxaNEoQgdHyEjv9ahYZDxtBel7rXmWQM39UscEWfMgWIFyNicQkE4aGjo425Gm0tpTZk1KICWt3obDPi5rro3eCUzwGS4LPrDK/4VkZgVkAVD5y5m8iXYInYWKDCRPhLzNaYODfes3L/V05hFGQi4GzsfaqXjX951q8SVzHyTMM0p0AuMY+IUTOw1PTS4AxT8UDjDzmVA9Xe+99HDB4geeaqrzxb0uYNqpDIjpF4I6aCTXlh2GKPW/OnO3DdKAe9xAn1Ro93twfdfM/3QFz4VtPS5nQcedQhh6vd9Ml6r8kFQ0cNWTaRoSmQAd1FnfyONrlsK5fm9wtgeFrQdx3qFgqO7/w5fPHUp/f81JbB42aAUGRwaPWzATYvTZzml652u7tmz2ARnnvyiYrtFE9zZkS9tp+Km0og7sg9dVJFkOF3i+Hm3IRQ6RIrbP7TPaobpmYDv5KDuB9c4I9E0
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(7055299009)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?wU/wgJCPJXXnpM0/mh29jaH834dvnrAl3bvaQyy19Qt+dwoIwFrEG7uo6/?=
 =?iso-8859-1?Q?Wf/c+23q909hbbecm6Dp2w+IbLRnANZOeh9YO/iH7zPgFOGu7/fcOITVrh?=
 =?iso-8859-1?Q?J0nGHM8lqs+NcEIZv68ZxMnjJgY2oBmAjpSTV/4BrEM7qeOHVgvkAelO6m?=
 =?iso-8859-1?Q?sZLfcjOI3e02bkg2GZ9SO/vGivsEHmXbfuR6vdkyxVUlEqFBh+0VmNgszx?=
 =?iso-8859-1?Q?5zgtX8qbcJMnX2+iBnG7Xd8FyxW9iAuRdoAQC0Ktlm6St3m0F36YtHMdki?=
 =?iso-8859-1?Q?5g85H5cM20/PfLh3WsiPMkiInJeZrTsiKmuIgPF7MlwnItx21t8SB2h+1I?=
 =?iso-8859-1?Q?TJJlZU+bUT3h1jwGiuWyTL/Y2aCHQILxucNP3iv71N6w4j6KGrLAn3yTtu?=
 =?iso-8859-1?Q?bxxUlX28p743keRiQOSET/0cAhnJ3kkC99AldiAMKG1A9De1o69Ccvxqv7?=
 =?iso-8859-1?Q?EEFY09Ng57+jgNAT4GOt2AA8LK/TvOtfTEdyLh+SFycJjdRc52cRysGNea?=
 =?iso-8859-1?Q?6DxCYrwu96BswZ5/Cu2o3J5/XcKV4gptHExZgOIKrpIfCgflYXX2apJAEm?=
 =?iso-8859-1?Q?EHFZ86Y6qY21zcsr87WHWyG7uqWiyBJpA3dr+Y8HM2hYw+B10Cs7qBWXpN?=
 =?iso-8859-1?Q?TxnDPaDUzBAaQ5+S0Ffn0ywlmWM++hLSjzEw7x5aub8ZphjBjiowZ1tx5n?=
 =?iso-8859-1?Q?GvMsiwHfEaqGdrozo2ZJqqXfY3DkTnZgGPVWJNruJA9Zm45JRbMVPToTV8?=
 =?iso-8859-1?Q?KRseZTU27wjCU82RNL0GY0cfkBrBLYD9542ZOcg0qyaww5TsC6lutQUJPf?=
 =?iso-8859-1?Q?0/r0o7DvFzYKDHplL1ujUnKc+zjMDtTMnLp/ZiPfq+WjCfi/PqmYYGrguO?=
 =?iso-8859-1?Q?s8h0puJzaZt/s8ky9JoDQN2eqJABkCjvQSneyJHsnv2+5HRJJ+DBeGLjoD?=
 =?iso-8859-1?Q?Zsdw7synv5zDjxEOsaIU1cP/BBMbCBJF7RtgQBDFUMk6pE1MYSRMdz/bqB?=
 =?iso-8859-1?Q?q0okN1chbgRr+CXEJfeVFC51ZiJlOMN6GgQYemq08fB825shYVUuIweeP1?=
 =?iso-8859-1?Q?laV5sJLyFMIFTHeSLAymd5aB/+pp/dvNH9BZ8YW3nM9N2ZyI5wVM8OeQi5?=
 =?iso-8859-1?Q?EV9gnFcdWOO8o3tO61JCLMKiWitkSfkcseCm+B52b8g3o8tpzM8M4hMaex?=
 =?iso-8859-1?Q?9yLfqykU4TT3CLoRH3rk9/Sbj+dnoL56DwlJxgdLu1xmGwWAzKAoEZ8Plg?=
 =?iso-8859-1?Q?HcTw+AUEvb/cn8USgC/jUTTtMLikmt4hLdpSJT+TZQJ4gFNUZzBJMKuo6C?=
 =?iso-8859-1?Q?z+3GQbYzrmfWJx9RAeYCYWg6j3vhNNOMEOkBtNRgZeJs/K6hOaK7uNUiR6?=
 =?iso-8859-1?Q?vK/AtVE99Tmxg2vugArQDsGXIYnX77BQ2ZvoYsv7YogjCawAkVHpNNjQLh?=
 =?iso-8859-1?Q?yjF7hPcYR8RQC50+qfvlqlJXnlupW6Ia4U/1CGijpohGScpASmYNjR6Mk4?=
 =?iso-8859-1?Q?q+uquMNjINMRPITSHMrV1Fg3dMArEr+KFdpCcS7EVIxymZJ4JspUjMW72p?=
 =?iso-8859-1?Q?LEKMjVEyU510GwRkK7KTQ/4T7zeNkRnLtMxBjQ9XDXKdu+w8UdIA2g2scJ?=
 =?iso-8859-1?Q?Ew2aw/aNuKPbHWObR5Dj8XVNoMoV/urOi1uT7rXjMWRUEjsBGurnEEHaki?=
 =?iso-8859-1?Q?miXUlWRzzaIEFUqVmOQM89dNU1BFK/N1ObzVt/IPr+bmRbFlYAXTPzpGRJ?=
 =?iso-8859-1?Q?fufrmOh9MYITi0Rwmd2dGiKbr77YIrG26UWqPEDV2fDQ7J?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vmb-tech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d0e2f407-fb6d-43ee-f45f-08df4e09e7f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 11:14:16.2947
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e8919be-361e-4fdd-b7d0-79a9f2e3ed0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /bayeJ+vldifjN8ND7JhyO6OcXRmi9pGlfx25NbV7/uiJ/XVUIly6MgHs+vYbthrIpgshDkNFq4iu5XzBqs6Gw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO9P123MB8415

The loop driver can receive short writes, but the current implementation=0A=
treats these as successful, potentially resulting in silent data loss.=0A=
=0A=
This can occur when the backing file limits the amount of data accepted=0A=
by a single write. For example, kernfs binary attributes limit writes to=0A=
PAGE_SIZE in kernfs_fop_write_iter().=0A=
=0A=
This was observed after upgrading a vendor kernel from 6.6 to 6.18,=0A=
writes greater than PAGE_SIZE to a sysfs backed loop device would=0A=
silently fail, with only the first PAGE_SIZE bytes reaching the backing=0A=
file.=0A=
=0A=
Commit bc07c10a3603 ("block: loop: support DIO & AIO") introduced an=0A=
asynchronous completion path that did not handle short reads/writes=0A=
correctly.=0A=
=0A=
Commit f9de14bc7e7a ("loop: handle short DIO reads") added handling for=0A=
short reads, but did not address short writes.=0A=
=0A=
Commit f2fed441c69b ("loop: stop using vfs_iter_{read,write} for=0A=
buffered I/O") changed buffered I/O to use the asynchronous path, where=0A=
short writes were incorrectly treated as successful.=0A=
=0A=
This patch handles short writes in a similar way to short reads,=0A=
advancing the request and retrying the remaining data. Zero byte writes=0A=
will return BLK_STS_IOERR, and oversized or non-sector aligned=0A=
completions are now rejected for both reads and writes.=0A=
=0A=
Fixes: bc07c10a3603 ("block: loop: support DIO & AIO")=0A=
Fixes: f2fed441c69b ("loop: stop using vfs_iter_{read,write} for buffered I=
/O")=0A=
Signed-off-by: Ville Baillie <ville@vmb-tech.com>=0A=
---=0A=
Changes in v2:=0A=
- Expand the commit description and add the direct I/O Fixes tag.=0A=
- Check negative completions first and simplify the early exits.=0A=
- Explain the alignment check, use IS_ALIGNED(), and warn on oversized=0A=
  completions.=0A=
=0A=
Testing:=0A=
- Tested patch on x86-64 with kernel 9437ee8b6cf6 in a QEMU guest. Then=0A=
  tested that f2fed441c69b fails without the patch, but parent passes.=0A=
- Tested on aarch64 target that first highlighted the bug, this patch=0A=
  was applied on a 6.18 vendor kernel.=0A=
- Retested all of the above for v2.=0A=
=0A=
 drivers/block/loop.c | 41 +++++++++++++++++++++++++++++------------=0A=
 1 file changed, 29 insertions(+), 12 deletions(-)=0A=
=0A=
diff --git a/drivers/block/loop.c b/drivers/block/loop.c=0A=
index a3325ceab484..be396324be40 100644=0A=
--- a/drivers/block/loop.c=0A=
+++ b/drivers/block/loop.c=0A=
@@ -287,33 +287,50 @@ static void lo_complete_rq(struct request *rq)=0A=
 	struct loop_cmd *cmd =3D blk_mq_rq_to_pdu(rq);=0A=
 	blk_status_t ret =3D BLK_STS_OK;=0A=
 =0A=
-	if (cmd->ret < 0 || cmd->ret =3D=3D blk_rq_bytes(rq) ||=0A=
-	    req_op(rq) !=3D REQ_OP_READ) {=0A=
-		if (cmd->ret < 0)=0A=
-			ret =3D errno_to_blk_status(cmd->ret);=0A=
+	if (cmd->ret < 0) {=0A=
+		ret =3D errno_to_blk_status(cmd->ret);=0A=
 		goto end_io;=0A=
 	}=0A=
 =0A=
-	/*=0A=
-	 * Short READ - if we got some data, advance our request and=0A=
-	 * retry it. If we got no data, end the rest with EIO.=0A=
-	 */=0A=
+	if (cmd->ret =3D=3D blk_rq_bytes(rq) ||=0A=
+	    (req_op(rq) !=3D REQ_OP_READ && req_op(rq) !=3D REQ_OP_WRITE))=0A=
+		goto end_io;=0A=
+=0A=
 	if (cmd->ret) {=0A=
+		/*=0A=
+		 * Short read/write: reject oversized and unaligned completions,=0A=
+		 * as blk_update_request() advances in sectors only.=0A=
+		 *=0A=
+		 * Warn once if the backing file returns more bytes than=0A=
+		 * requested.=0A=
+		 */=0A=
+		if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)) ||=0A=
+		    !IS_ALIGNED(cmd->ret, SECTOR_SIZE)) {=0A=
+			ret =3D BLK_STS_IOERR;=0A=
+			goto end_io;=0A=
+		}=0A=
 		blk_update_request(rq, BLK_STS_OK, cmd->ret);=0A=
 		cmd->ret =3D 0;=0A=
 		blk_mq_requeue_request(rq, true);=0A=
-	} else {=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * Zero return on read/write: on read fill the buffer with=0A=
+	 * zeros, then end the request with an error.=0A=
+	 */=0A=
+	if (req_op(rq) =3D=3D REQ_OP_READ) {=0A=
 		struct bio *bio =3D rq->bio;=0A=
 =0A=
 		while (bio) {=0A=
 			zero_fill_bio(bio);=0A=
 			bio =3D bio->bi_next;=0A=
 		}=0A=
+	}=0A=
 =0A=
-		ret =3D BLK_STS_IOERR;=0A=
+	ret =3D BLK_STS_IOERR;=0A=
 end_io:=0A=
-		blk_mq_end_request(rq, ret);=0A=
-	}=0A=
+	blk_mq_end_request(rq, ret);=0A=
 }=0A=
 =0A=
 static void lo_rw_aio_do_completion(struct loop_cmd *cmd)=0A=
-- =0A=
2.43.0=0A=
=0A=
