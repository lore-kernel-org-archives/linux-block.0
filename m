Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574242;
	b=Ifq+kE6ZgCuwWQPndETBTxSWXadEVUBS8nrxK7lW6CHjYlNFP7qqFT6isw/wMRv3VdmP
	 nPSEJTcgSRDvnNLxvLbxhIV8KOJa+euYLTVIoYztvLPeS8/d9cvQydcySwonUk2nmf9cx
	 a3uL7zyb4pv613wP5hdFQ52BfFVcjSuy8DYfe2gNK8CGW/Pnt7iv1ION2vWODLGT4Ckcd
	 pwS3qPt5Yk4ANodknrpq34tI0MGN/BGwzE21kUVbZ0SdSZPSoOc9Avw3p93z/Ln1xrErA
	 Nzjd7MrpNxLTgLnnR3bxhfYOyPQeyrSu8zIjC83xnv+ImLZq40cKF7R6fwocCqKTarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a7WWls991LGEeyZtFFX+HmBXMGKkhvmo6SxoMGirnkM=;
	b=FNp7kd4HIuCOi7QLZeHs6YVkFEe0N7Lbe9GFkq6/PwD1J6DlY7ix0kVkmLmxAEtSSX9Q
	 PtHxgvuYdyGBtsQJR6JQ1ODB8WBeIBuLn+fp8jDr1zan6Qk0dyYCLmzsuEMwdEcyD2WD/
	 MK8wXO5tMwYF/gfz5ndlJIh6hiBB+w/ffDSVpfKPe810lsdnts3b7v5HHCskMcSSoKbdM
	 9+zf3OqCWFOFOkmngjrUI3musTXWQoS2xXM0/EbEqbPUzHZ2MCRwN0fMzCRXLMLNmMFlN
	 aA1iAB/UPZ9QJBB7CH/9wmaLn5ZUB+roh6EJMOe//Rjz7fu1Fkru3aczaRO3Z6qmrmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=philpotter.co.uk;
	spf=pass smtp.mailfrom=philpotter.co.uk;
	dkim=pass header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cU5VD0Yg;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8ACF606A683
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 19:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8ACF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cU5VD0Yg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso4764778f8f.3
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 11:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=philpotter-co-uk.20260707.gappssmtp.com; s=20260707; t=1798574240; x=1799179040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7WWls991LGEeyZtFFX+HmBXMGKkhvmo6SxoMGirnkM=;
        b=cU5VD0Yg7U98wP5S+mk33FWSYrQYH/HSwwrRBH9k6IMYmyHK2XStcbzBeZOLUQO678
         g57Hb9g3hhY4YC8nq8tKddAY23qjWsuDWYZcyfM0UdtM3zAGLxUwUxjA5yV/SYPky5tY
         fTIkTkHzoNT/RC3/mALKxECJLKdCmpew3P4w21s+A5qG7Z3XOrFjeaUrD+iIUh5eExoa
         kXgftofv8M5hx8L9AP4bkNEWFTY9qidNA5yZPQMRy2UpOzGz5qZXjU8GAvCGjcCKr+NZ
         BF3WOyVE14p5IVBDwu/8POqesRfl0tfsdxu8Mhit4Yuk98CKdkhVvUt7O6J0OADbNiYV
         2ofQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574240; x=1799179040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7WWls991LGEeyZtFFX+HmBXMGKkhvmo6SxoMGirnkM=;
        b=IMWR0GW3jNBQm4QCukAaa1m9rdhQaC9dxoaZr1F8bLola8BRJ87JQPE8cZE4YW3/Og
         e+lbcWsuQPbqYylfPpGja8V1jqgKznVyryaLaa4Od/W7gUF/vNODfJXoaKOoyaUKKP5e
         6fiPnXaOoF+pN2+AZaAz+xAJi4938Ik5R3XmVESSl7p78lDwNJXuvllhawS/WP2KzFTA
         t+LPe5RSO/H0y1dCFMagQNzZQJQTrGR/yODyI6A/c0iIWht35AkiSJvG+y20X39y4msk
         jcaTxSzfXmh0yc2RIZMWVKrGkFCXKmJ2ZzL6oJzSHBsrMoGE5mFQuMfDBPrXTnPGKslO
         kxdw==
X-Gm-Message-State: AB4q+uFJqbaAP1Rpq0JHEwK03H1lu9nEM3HUq3X/Vq9SO+ox++Abq9yi
	RlNgnrFIc+mIfqyh9jdgMVsNs2U/S/JRxUlITxmVcdIfFNo2B0BwXxF9m81flXE5LKmRZyTOWOU
	NZY/tA54=
X-Gm-Gg: AZFdTZfeRot02aA7dggdI86xqBVizykJoGzNdkTVB/3tyOv47WLE9Tv3WUAKtSgtTAk
	XEyipfVUkkpmjOeGgHfZDi5h4pcgrnjJl/+k7Y468Yic5MFZY6STyR12OREkqV0Rbhl+HzWYJU3
	X1MgLYQRVaXKOtV/Ap0yNd1lJFgrXpjOmGE0ddfFBPZIwCuYA782mDm4qbP04FZtWxIWo68X5Pn
	eO/3yUewW1OmwZ9h9U+b3ElxoTaW0uvCwQbRYyUA/Tu+6lcyKzi+Kw6f3Ea7Ekr0RwedS6w2/wr
	7NWAKk0EJIqMBcXVl5PSYvsbw+20EPPl61T6EWH+WjRoqR6bjZ8OawFj4VVqIUXOA514nJRT25v
	2ZyikDhAuX6kEhMF0PThdBN12oaasA3btoysGop/+VZKfcEvN0+28bUsE0xQpf+qovPtHdCx8Jb
	Mn+44Byz849nL33HtQQs4QNsv/G3ZoW4HWASiu0cVRAtNwzu8jD/+BgtzXJAv2jlHd3T9bOqfur
	vyO9EXa3/KO8laCKPaamX5ckoxw+v6XrgpUEhZtoq+AtflTMtZrTCN8lpbKmnH5dvkpG5MeYVoA
	anVy4zeGxDwr/+Rog/EINg==
X-Received: by 2002:a5d:5d10:0:b0:4f1:5659:e75f with SMTP id ffacd0b85a97d-4f15659e93amr24682320f8f.15.1798574239243;
        Tue, 29 Dec 2026 11:57:19 -0800 (PST)
Received: from KernelVM ([2001:8b0:df16::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm46619804f8f.15.2026.12.29.11.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:57:19 -0800 (PST)
From: Phillip Potter <phil@philpotter.co.uk>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org
Subject: [PATCH 1/1] cdrom: Validate MODE SENSE lengths in cdrom_mrw_set_lba_space()
Date: Tue, 29 Dec 2026 19:57:17 +0000
Message-ID: <20261229195717.1077-2-phil@philpotter.co.uk>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229195717.1077-1-phil@philpotter.co.uk>
References: <20261229195717.1077-1-phil@philpotter.co.uk>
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

From: "Hoa X. Nguyen" <nxhoa96@gmail.com>

cdrom_mrw_set_lba_space() uses length fields returned by MODE SENSE to
place a byte in a 16-byte stack buffer and to size the MODE SELECT that
follows. A device can report a block descriptor length and a mode data
length that are both larger than that buffer, and neither is checked
against it.

The store then writes a device-selected byte up to 64KB past the end of
the buffer. cdrom_mode_select() can send up to 65537 bytes starting at
the buffer, disclosing stack contents to the device, and the same
cgc.buflen reaches scsi_execute_cmd() as bufflen, so a residual reported
on that command zeroes stack past the buffer as well.

This is reachable from cdrom_open() -> cdrom_open_write() ->
cdrom_mrw_open_write() for any device that advertises MRW write support
and is opened for writing. On a desktop host a removable-media
automounter supplies that write-open, so no userspace access to the
block device by the attacker is required.

On upstream commit fe6ff8d5d675 ("Linux 7.4-rc5"), a build-specific
QEMU/USB-gadget proof executed an attacker-chosen command as uid 0 and
created a UID-0-owned marker, with KASLR, SMEP, SMAP, the stack
protector and IBT enabled. The same chain was repeated against a
distribution kernel on physical hardware.

Reject a block descriptor length that leaves no in-bounds byte to store
to, and clamp the MODE SELECT length to the buffer. The mode data length
reports what the device has available rather than what it transferred,
so a conforming drive may report more than the 16 bytes that were asked
for; clamping keeps those drives working while bounding what is sent.

The issue was reported first by Jay Vadayath, and was independently
found during security research at OPSWAT Unit 515, in an audit of the
device-supplied MODE SENSE length fields reachable from cdrom_open().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Jay Vadayath <jay@artiphishell.com>
Closes: https://lore.kernel.org/linux-kernel/20261111224541.56371-1-jay@artiphishell.com/
Cc: stable@vger.kernel.org
Signed-off-by: Hoa X. Nguyen <nxhoa96@gmail.com>
Signed-off-by: Phillip Potter <phil@philpotter.co.uk>
---
 drivers/cdrom/cdrom.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/cdrom/cdrom.c b/drivers/cdrom/cdrom.c
index c717e35ea2af..317816e6eed4 100644
--- a/drivers/cdrom/cdrom.c
+++ b/drivers/cdrom/cdrom.c
@@ -555,7 +555,8 @@ static int cdrom_mrw_set_lba_space(struct cdrom_device_info *cdi, int space)
 	struct packet_command cgc;
 	struct mode_page_header *mph;
 	char buffer[16];
-	int ret, offset, size;
+	unsigned int offset, size;
+	int ret;
 
 	init_cdrom_command(&cgc, buffer, sizeof(buffer), CGC_DATA_READ);
 
@@ -570,8 +571,14 @@ static int cdrom_mrw_set_lba_space(struct cdrom_device_info *cdi, int space)
 	offset = be16_to_cpu(mph->desc_length);
 	size = be16_to_cpu(mph->mode_data_length) + 2;
 
+	/* the device picks the offset, so it has to land in the buffer */
+	if (offset + 3 >= sizeof(buffer))
+		return -EINVAL;
+
 	buffer[offset + 3] = space;
-	cgc.buflen = size;
+
+	/* MODE SENSE reports what is available, we only read this much */
+	cgc.buflen = min_t(unsigned int, size, sizeof(buffer));
 
 	ret = cdrom_mode_select(cdi, &cgc);
 	if (ret)
-- 
2.98.0

