Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376941;
	b=k5yyd4PaCf0WYJYvRaDgDDT9sNbGtUeRoRMe8Sqxi+qgazTLLwTWusmgDGdaUCvTf+QL
	 N1uA58UrN00eY0UqQ63Ni150QruT1WGJ76i/aEtdRBONcgqOvajtgQbMG1IOC8tVBi2EM
	 bzrpAgWH1Srr0VYB9Yfo6WQDJPsVwUNXM9l9FsXB4n5tf+UpeAulg2EYtEWAmEGQneXeC
	 hu5dETQZ7F5eQtH+w6djpwCFgSIrQwRTUEzBVfwwChddyY6tOn6U3HspFulZncCt7IKiU
	 rEsdeYV5YrNibfpJt3hyqeimmH9Evj/gvsXWP6oOyLwLa+hiksK6JbKt8pU9ELjEkwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
	b=Uiqd+N+JnqgEsxHKBsGBXm3ZN3zqZs6nQvNrkoeVCMCdpt11ImNPF4wAle0qnEBfldWB
	 WSCBsrCpaz39SQ7GvKi7AyfktcL82k5DWWmoxItpOTpP6Ux8fygJF75bJ1hgxqjxog9YE
	 DaKMaEwBnMBh7atW+mlO4y1y9dgzlg59Bump7+NVNILhkEbaBWkYqmdEdqZAtPU0ui0ey
	 SdTPyqJLA+sUh3v+TuHDscx9ZOCQSLkM8+HjkFYMFPYKI051nBrJm0Ztwk/tNfKi+Rt71
	 5SDk4wwy4z5yi1Dy8ttFDPiho9svslrY1tK/DZPL3XXQMUhKWPBk8SsEAI67C94B9RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=CqocIAk1;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF460606A320
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 13:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF460606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=CqocIAk1
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so2475243a91.0
        for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 05:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798376940; x=1798981740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
        b=CqocIAk1B3kqrKfZ4cQ2va3Rse/uBMHUHTzI9gYZ448019D/5sHhilYWu7YO7510w2
         XrrbML4iMnEtQF0sWNVQzob3dGsOFMOAIYNCJrd8S3J61E125zk+v0e2b3v09HpCIPTu
         5vTbXTgeclDtDf2wc1VIndFHR6W3s+R4ckeYo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376940; x=1798981740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
        b=Jva5/+awKNK/GpxV3YGD0n7JgMxqMnt8sI7xd3jLxg1juhAtIIuuSmpgwFWQzvSwbl
         4rLvNvOD1S+3TgVV8P+Xe38015pECRIyHJ5SDTJmu1p/uLPwHHHdfCwevQbJKemNNZj4
         TNtDHt5m2WrmulZGRvdpAAPbdlfE04yTEEZiqJ9Pz0Grbl193hJuSndFO6E1bzvLm+O1
         IViCU/V2jp0sXdElE/hMqkcH8IF1H/hZZ4TcwjVyPPfF8/x720+O4LazDyDr2jIG2RJ3
         ee7BGSCtWC2PeAZkW7qwlOfA0OPIU4XvOmL5OokPB4+T+HR8VvRG8tIzHsZD63Cthil+
         CnzA==
X-Forwarded-Encrypted: i=1; AL+hErGqE38eQmzjk98JNiniYgsnpVI/lMnR0NX/B0+kUP81y/IuITpJkxeJVcfVmiCJHQPWnkBbyPTFG9fJtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeapR97ZGd8AZDhBzH7Dvzkf2qzc1yPdlU1NCWamInUYcSiIlG
	+zSt3dzo872ID1yprkEZ+ChsADWhoW6WK88GPnug80YCrsz4XBT+5rYdAoLLIGRahQI=
X-Gm-Gg: AZFdTZeiR6j6QvqPjEeRn1I7g20JZwijREy9QSUdt53X7V3A3gNdxCryg8RKilyqaBj
	PsmSkRSImPo83rbj7LgITzg29IJ+Td9VQf5ox0BOLDFSIYqyyzsLTYN6Z5q2jctyUiA/DJHt2vE
	gLhOsYUZDnKOWy9AsPKiYr+NcL0QEsvGazbNAcp/ImTbAxlgJRyDzOF6bUxxpe4lPOyzSAvteIV
	6ykhUhmzY5Lo8Xuj2awiEjCqQ0SLhISOIXJxCoq9COrbvOCMtzQ4DvIanxjqluVCWWjCqdv7JqS
	9dZASKyrecoyh7+sqands8gVdhju9m31ZlPUmHkXJQ3tQdKvHFXrv/qDBJ0SIpRd1OhwTKcJ148
	EZtNy0JgzPZzewqFfcvDUXuvnA8904k6IIHUy8ej+KKb2REBIEttfjox5SiqYXUC3tytN7rJIwE
	jXedhAUyV/3CJHY6TqVeqk9c4nWszLBrUONFgKlq864EUSMj4TuygO/iyDN8l2Xzi3gRt2a0KwS
	Pu+MYDCleujmurIa07P/R9qSZTlule5wgZWCVL7uceqOrypxzMcCkOkvgNl36lgWaNNAt6A/4HK
	cYL01FLlXDdgRhuUWRfrC8Fvguloo6kFn1WZ8KBsW9JfQY1jN7F+onAssTQ/
X-Received: by 2002:a17:90b:268a:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3bbbb0e8a06mr12778991a91.8.1798376939793;
        Sun, 27 Dec 2026 05:08:59 -0800 (PST)
Received: from shiro ([2400:4162:2428:2ffe:7fdb:cded:ab3:dd95])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm2838672a91.6.2026.12.27.05.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:08:59 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: axboe@kernel.dk
Cc: hare@suse.de,
	linux-block@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] amiflop: Fix regression with multiple drives
Date: Sun, 27 Dec 2026 22:08:44 +0900
Message-ID: <20261227130844.908512-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
broke having multiple floppy drives connected to an Amiga.

fd_alloc_disk() sets first_minor to (drive + system) but floppy_open() is doing
(first_minor & 3) to get the drive number and ((first_minor & 4) >> 2) to get
the system.

The issue in fd_alloc_disk() shows up when add_disk() is called for the second
drive as its minor numbers overlap with the first drive and add_disk() fails.

Fix the logic in fd_alloc_disk().

Fixes: 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

Spotted this error going through the dmesg on my Amiga actually looking for
something else.

 drivers/block/amiflop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/amiflop.c b/drivers/block/amiflop.c
index a477ada6b1ef..d1d8ecc02a03 100644
--- a/drivers/block/amiflop.c
+++ b/drivers/block/amiflop.c
@@ -1843,7 +1843,7 @@ static int fd_alloc_disk(int drive, int system)
 		return PTR_ERR(disk);
 
 	disk->major = FLOPPY_MAJOR;
-	disk->first_minor = drive + system;
+	disk->first_minor = drive + (system << 2);
 	disk->minors = 1;
 	disk->fops = &floppy_fops;
 	disk->flags |= GENHD_FL_NO_PART;
-- 
2.55.0

