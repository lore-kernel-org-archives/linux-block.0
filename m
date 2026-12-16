Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418153;
	b=U+HlsLRoaaEm86moj9twTYZ1j1F0M0qpwOPNZnVqYjVM9cJNlZukzzuzwImBUWIGV6ec
	 WHCcf6DAuYw91XfSUAlUVuSxBSRxdiIBFcROcXfE7A9kgFKb53YpDJqNXw24HoO6hwF1f
	 f0JpHjvnLIREVk5LZ/YerIQyNTv21BBkbXNNBpGExWpAIxTB40Nzih0KJTtQpAHf6gwTl
	 Snqtjlq/9H/6DOTSvqcZxQasJMH20PsG6aVeGhDlkzMon3GrCNPpba6RYHgVGCSrHC8HI
	 MpJE6lWaVZzC9/SI0O8ne4iTYVZcyUpU3OLauRaDn1PduPJlIUndOJw8fm3oFKx1XhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
	b=TMuhkA4k5rsnvKcRZ0Xd+9Q94qFVP7Mt09pNXEd+2mVHHcby7RexK1AjO3g7PMZ/Sth2
	 J7mAYNqIEfStQJdNiv9+fGXbQUmaVB02Np3AtHMQ25Vpe272r7MNCTWkINHPlsR+Z0Ya8
	 Z8R2EpkfHWZ9jUZ7HDT4LrsIvv13XDlV9NlD9FrrwZVRdj+tdpGfLnbBmUSUoyAY7q1P0
	 jA6V43QfRk03ChzNV1QgLAQNc8O8mSjPUKbIW5tVAm2HNb8n62nHFTyUVkWe8Q3L+zVt1
	 XHjaDDx/ymoIZsGUACUzTWEGAXO8EJi0AvjZRB+0iXWgRdbc5JZztwEzssRaGmetWqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IVIT1pzg;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F04B606A680
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 10:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F04B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IVIT1pzg
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3ac4ac65bso144298f8f.2
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 02:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418151; x=1798022951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
        b=IVIT1pzgoRoDmyLoZxZWdgkWjBFYOXKmyIKWWXdBVGDBRvktqzust32VKc/MfwSjxl
         wHhEDSWpPMYvdx94/Fjtk0351EWeMXAbHLwdwIYsa+ZxJPgXl2FluqcGZvan+xB4UIuU
         tSh8QMuyHBO11zadH+Hgnnf06oW20/Vh1P6f9/IUoBHOWSxwx55hjZarLhQMk0Y7Wjsz
         BeGI3/UaKEEYotgbq27fGPLAq88rL45PtKwkB7rbIkjlaXrc2Ugm33xLMHdbdslSP0v1
         kU9ZQbFZ05QgWxxDkF4R/X/Lz8y4ybBBcWgmak2EkRmeEKbhcAQW0UyaiH/gNrMBOPtT
         Lu4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418151; x=1798022951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
        b=IeidybDvW6zprv5TDAANMcPnQwkC/FkHrX9aplvCt+EFrxjKzCGPEhcbs6SpG9lAqi
         198NZL2kRP7OifEYYC4GGaSF7J2v54z6zYJ42kFa64mfJAXx6+60gYCEPnDCoWC58Wsa
         rWvBEFTTx7RoB18cxSDgdPGbYPxQs4NOnsXEUjWarforeI4ylENG9W7BfNuQ9bKZUoPl
         dFhi4BMiBBUhn0QUT8kGQHkj3QkvBvutYw7VWcZBF8vjWZF4cbDccDxsolUWwsX2srVG
         8fb1APzKw5kuDd2g85Iu58kafqjl+BTFSbqgzJXDgC/tjDbtEXlJcV3WHGZjD3YhGZ6C
         ne0Q==
X-Forwarded-Encrypted: i=1; AL+hErHQH4am1ODXjLG3PB//5OX7qwpdcKN4Kq5aaow1Gf+bM/FFjtdm2BuBPVu4KzbyTgOFpXk1eNbKFrBv9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxGwk/JrOPZIXggtIEqmQJpcE34wTkfwyf+8dOTmrdmm2c7lmk
	Mbbl3Z1Do5iO7+PlM/xNdQ49njv7bCVCKsqzb7gRjYFLmS4Ju3srGROZNnHzwv8Xb4I=
X-Gm-Gg: AZFdTZc4puJEarKIP34KMUerh4Qh66gT1RcOySj+s5A+a979bK+VP+iMto8J8Nq2Pun
	WZ/Bi3Y4dHIsjzum3S0i0tl198e0fEY1qDRZj2cnC4MokIU8nRL/T7ThbMfy0umHdsT6dCNmUX8
	GOyD/39KV0LX6kDu/kEOFlht1gXL12QkZ9D4z+8p2+HEiRnoBrEDbY2qI/UimhjgbzNOY+x7jsI
	IXTrhWCPRiXBupZm9LM6JCEfbTwTxgV6UefhOjC9ofSFkzqy6DSqaOx+vm2ChyJSfNCDUossDAn
	7eSdPbu3T6lxW/OxYRKb3Haba93N1e6FJIo6xkGQxTDy2+MZkXG68EcvIeBHlmc7O7lB3UheQPp
	3TaiISOWuoFK892QMGrMtLsIGq9SU4x4wKlzdBFyUXAlrHgloDU41T3hjHgVYJw/FSRJK1UTa8N
	/vIuKVWSxbnF9EMyu+Ja+7DBp9UMB9Oo6iFoj/906u91xuDPTtmR5Q9dEDzblqmGsdHzM80/DkI
	fLHNFIX3k8CgWtoFaMbLyhvSIffFLyH3Rr2TfpvfLe8Zor0SYxsFVD75MLB6dj4AX+of+kSCWDu
	S5M8nQcKvz/B8vAVO/mL0h/1/UIAmncdyxhTvmGaVcqQUwQHnEYBkQtsYDITcR1H7cQLGb1DDej
	9gPrSv2pWJYr5ftabv/g=
X-Received: by 2002:a05:6000:2c0a:b0:4e8:fa8c:7b75 with SMTP id ffacd0b85a97d-4ea5c6fd08cmr4142129f8f.5.1797418150756;
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
From: Jack Wang <jinpu.wang@ionos.com>
To: Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>
Cc: Li Nan <linan122@huawei.com>,
	Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: [PATCH v5 2/2] md: suspend the array instead of freezing the queue for limits updates
Date: Wed, 16 Dec 2026 11:49:08 +0100
Message-ID: <20261216104908.609655-3-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216104908.609655-1-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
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

From: Jack Wang <jinpu.wang@cloud.ionos.com>

Provide ->suspend() and ->resume() for md_fops using mddev_suspend() and
mddev_resume(), so sysfs limits updates no longer freeze the queue.

mddev_suspend() only waits for active_io, but md_submit_bio() reads the
limits in bio_split_to_limits() before taking it. A bio already there may
see a mix of old and new limits, as with mddev_update_io_opt().

Fixes: c99f66e4084a ("block: fix queue freeze vs limits lock order in sysfs store methods")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Jack Wang <jinpu.wang@cloud.ionos.com>
---
 drivers/md/md.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..c9fa4e99569a 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -8669,6 +8669,16 @@ static unsigned int md_check_events(struct gendisk *disk, unsigned int clearing)
 	return ret;
 }
 
+static int md_suspend_disk(struct gendisk *disk)
+{
+	return mddev_suspend(disk->private_data, true);
+}
+
+static void md_resume_disk(struct gendisk *disk)
+{
+	mddev_resume(disk->private_data);
+}
+
 static void md_free_disk(struct gendisk *disk)
 {
 	struct mddev *mddev = disk->private_data;
@@ -8689,6 +8699,8 @@ const struct block_device_operations md_fops =
 	.getgeo		= md_getgeo,
 	.check_events	= md_check_events,
 	.set_read_only	= md_set_read_only,
+	.suspend	= md_suspend_disk,
+	.resume		= md_resume_disk,
 	.free_disk	= md_free_disk,
 };
 
-- 
2.53.0

