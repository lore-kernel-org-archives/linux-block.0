Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453829;
	b=U1JfvgFyXEfrNQf3CFafeoFr5I1gA/3OxOtOe4x5f8nJ/fwp/ZH7bPoDQPIv3xql7QMH
	 QOxIZCOxo7wU0tk41yBOOQrDWuKIQUpGdyRwhSYXm67cZRqmSECfTyhu/E89pcads4WJV
	 byorrrvx/wqjfnknbtxEk7ldPN8hIz1KJ3S1y+fGDrLp67m7RDpmB9UGEB5a2f0AWBinS
	 GRyoDbHapTA5V3AXNBF8CYZi4wbqhdnRfA/qn4LzZmHhzmHUpZKkrBQwDkezERs7j2XQN
	 ItaLcW9RdZkkjxoMh13FxuCOA4+2mcAjTWOTHkjErWsN1ayozpyqCOEEONe0wNjiSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453829;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=VPkIeZ992naf5r0N5ovYP4Gl0fq1FbhrX86Zu6NlV5oeMumLYZWvuXlN/2XtorVlIwF9
	 LHI2xbnmd3dugW7280w945R/bkC4GKaeUzOxtcumUwUNbU+SnMiULiV4+M/lpP2AdPd0E
	 DR9xz9nI+H26SrikDJEaOUfeaIeP6xwG8Ct/4idSLuoqTJ0Sag0FbpLeXd0vJF23M9U4R
	 vXQMpbBQjxnkUtvNJFA/obhhOVdSdI8huVEg53kfYpZgH5pEyP4DCYlh+T1HQH/tBDitI
	 IgKwQA8nk26CU4xd3KWFaL8QSqtDiDqQgWqxOg+1eSnmm58amLC2I1oqd3itcsPK8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C90606A68C
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 10:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C90606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-58891a2cee5so5325280b6e.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:30:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453828; x=1799058628;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=DH92J25cvqu19p4U4162BczsQPwQtcd4fCQie+ZzNoDhkPpvIPh0ATdrFJWEbVeukt
         UvM+pe5azQ3Y0/wZES2KtkDBy+nlytLlePG37KNwGuxfz3nimMCLvsFU0N2jmmHrsIGA
         LBOsQ9xCWNIT41dWFfuarMTFa5YlPNN1Nrvya5phNt80GxieLB4+ks+O8ihhUKGbypUS
         SkVhKW362d7SrWLhETCtkyHQ0OLdHRkKu5SWSACeCcz2lN6ExaNX+QjsrA9vuh+ps4M1
         ZDZNWeSDRn+trYvQRCR7dNEfv6CfItJP9mWo+CfSycdi7b6t+H5Crd0Wy9gDyDwO8iRp
         pHmA==
X-Forwarded-Encrypted: i=1; AL+hErHOc9FbMpl8yHV1NfH2nAMVepnBrMBwzOlm9glfdWfN049aup2wB9PcrrHRoiSve8Y4pHg4FADVmgKT0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnq5VRIow4texh6MgfEXWnps434c184b10xP7xVyFHPDBX5FRM
	xMHOzy2Y5nskDD5+azuWFSCm1hsbWLZ/16xW613X214DOffD3wtICyCpXCTxf7uJObyzs4Edqz6
	N8GJCELdaf+EMYcJMaDzySAxrLco8x9bn7cwxvlnOfkbYZCPa+IB/L4d1DyY=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1310:b0:580:4669:9eed with SMTP id
 5614622812f47-5899d8ba5bamr16828559b6e.59.1798453828638; Mon, 28 Dec 2026
 02:30:28 -0800 (PST)
Date: Mon, 28 Dec 2026 02:30:28 -0800
In-Reply-To: <6adfd148.3a3d6196.2ecadf.0026.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b323a44.00b9346b.be1cf.075e.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in blk_mq_put_driver_tag / blk_mq_tagset_busy_iter
From: syzbot <syzbot+106207df4f48565a7c02@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-upstream-moderation@googlegroups.com, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
