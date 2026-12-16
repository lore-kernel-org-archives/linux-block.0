Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418152;
	b=WHka462QFMlup6CgCnyv2xYzdUoU3BLWqAUEnrxFS+mzjTXF9X3NotIUWQzUX0IQr6z4
	 HMtBKJSO1cMqrlfoVUMBzOX5ICgJQQ0DA5ULYNnyCR3TlAwSgyKzy0XmXA88KKdZN5otj
	 U/Mp0OiymH4nyqipUQWObQxeA1ValkotUqGXfj/U7iwNu/WwJlI0SmFmc6Bvy6WpyTQkN
	 1gy93anhsrVrJsp4CRrC6sAUlcOmS+iiAZmy6yY22nUidjQVFyBqEmMYOqU+kw7P1nRRG
	 VcburX2rbL8ksfeVSmPQWY7A8zlaeZWZ/XCfaHz+DTs+trosjwCOzSHJMDIQXgFNeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
	b=w9+XO+RcNC8BdlS/L+aL3LgvynTVquJ/jUsfzoRGj4WGFpuyO44x3DzZ/U0T+vx66RGl
	 Cpnea0uzAFJX6ISDC5SqktMYExCYkTtPQa4+Tqn3eKCzzyd2K2LGpQPoHf4sePSFLJyle
	 g/s2uRCkTPwkf68O9Z2YlC7IBQhbKoWiBP+8BhccNaYNr9MykpF1ykCar3S7/4rcLVzcT
	 wtgcqFClKPIQ4NX6j6pI3w7/xq2+c4N2rCovV4AWbTYP7YrtVcmymj2D9j1QsdgNGNIT/
	 /GAZZkeZGNePn4evOkkTZZe1JBTTbS0E5iigowVGxbuJcHas9WX0njkJrXeU71Hpn/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iX3+gOuR;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A401606A321
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 10:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A401606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iX3+gOuR
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a8eed31158so95634f8f.1
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 02:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418149; x=1798022949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
        b=iX3+gOuRuZcbI2qcg5SOx9AaM46+50xhHkDUz9L1l9cQdLcUnqzycFiKx8bR4qpgOf
         SZR4hSaD8wBJmZVBg5iBr9sc6IVyaKzUF/DIIJmfgK7r3pltyzvUwYHPqAP4O0XGY53n
         KOV4KMrTJr3LmtTtJ7QTA1li/8LHC8Nu6GTEjYB/cOE/vDOE3T+k9798ImuHxCrJnfbA
         vSOiRJU/GB4Hm9mWaALKN8vyUdPMuGyuRryvgXs24CxIrpG3hkRqPTfU1ioFodYnPZuS
         dMEWxZ95Evf+4a8aMDfeQjVTxIQM9g2UROTHff7uc6IeK7tibxzmoCmL2bReBQMxBPe+
         akmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418149; x=1798022949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
        b=G34yNaJVBpyFco5EgTbhCc90YYzFyV3WFQ51R5jM9hkUhxC0G9tGhdrD676X/d7OCl
         dICZjm0C5tXFcISnz2o366FGm2Bf2oo9bG8JREigh5oQh+btANzwkwpkhYCI8zw2bsoi
         fuvC+DjnUpuz4mEJz3XKZuHjEanO9hycjiHcv/a1laE255AeZSJIukRYYVOQTgGFBGZg
         5mPmq7QX2nwZXK+LNMsQr9ml660dQiVb28H8alQ0GZLCOnZSugFx3iTJumFCdTy9Ourd
         o3ozA05MnJT+NCq7zFu5Jbq6AvTVwLHywiypo2iPS0wEec/yxCEwTrZGLjq3nBdl5xBy
         MWYQ==
X-Forwarded-Encrypted: i=1; AL+hErGrNubW3nKsEp40sKUc8gZWB3ySrERk4AzyBwBmtMWNKwq23wMBoQWINwsvNCl/zKrUBg3Ck5FndXaHrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgEnjqok5lAT+EKhQY0Bnt9HT6bU0Y/MUJZybszpI0sn5NMUWk
	z7JnSvqcSM/TtH2El8XjNzScbnhyWuYpfwqcF8bax43qfPt4/ifI02rM+bOgxrQMOzY=
X-Gm-Gg: AZFdTZdHqZwwcDOEkQB/kN+yRjeEcl2p5pJJtN53IJMO88uqt9BkN8vNocVMD7i9mFk
	xf+bxcvPrR+vK79dl9eds5shNJg4a2kKtU4C4dcqVY6a9stB5mc0JmNjPtZz++bgbxcaj3plO1j
	Gxh6WEK1Vw+DpVVEcew4z6BDC9Yfb1OiVPYkwnhC3M3bN3RiLi9uZ+0FvRkBETfydUpKacDisoR
	vdT+HKZORYogHyWRY0pLJM6iPT3GOZF9G1nTOo8ct6d1Luvw038OxC7E5LVashNFiOWx/kebXDM
	1S6ZdQFXrY6DWqcf0fx2cGqS66/WGDrQhJ14tREfdsYPIklvYemqCpHy2fjV/NzgK9cfWKYKgIn
	sAVubx/Bizt0mXOhqoDuQPDWgqZ0FV0/qDZn9AAdTFwOVC5/AmyuH1YZTKqrduNqi6d1lopsxTD
	9Ar4/Fl6CGRbcNFEhxDdFmV2oSs0Ng2rauTmcAWpiM7N7l2dEw1Qo0H20ph8+D8twWtJsyQzB9s
	g5Q42PYbg7jEB9YPur0HUnp6zcox9RY0GNyJqv+uUGY+Eo9GrxSm0Dea/82ad07VsuM1Go0I5TV
	c3FtXagCTQllm1naxwmGWvH6OPTzF9rSuZaso2oB5TigJrOzG76UeF+wYDFvpdbokB/BFt1zTCA
	ojcUWvICgdhCVHDoLwHg=
X-Received: by 2002:a05:6000:420c:b0:4e8:dadb:3c27 with SMTP id ffacd0b85a97d-4ea5c13b893mr4086925f8f.5.1797418149442;
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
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
Subject: [PATCH v5 0/2] block, md: suspend md around queue limits updates
Date: Wed, 16 Dec 2026 11:49:06 +0100
Message-ID: <20261216104908.609655-1-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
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

Writing to a queue limits attribute of an md array while a spare is
being re-added deadlocks the array.  Since commit c99f66e4084a ("block:
fix queue freeze vs limits lock order in sysfs store methods") the sysfs
store holds q->limits_lock across blk_mq_freeze_queue().  A bio parked in
md_handle_request() while the array is suspended still holds a
q_usage_counter reference, so that freeze never completes, while the
suspender waits for reconfig_mutex held by md_start_sync(), which waits
for q->limits_lock.

Following Yu Kuai's suggestion, let a bio based disk suspend itself
instead of freezing its queue:

 - Patch 1 adds optional ->suspend() and ->resume() to
   block_device_operations.  queue_attr_store() and the integrity
   flag_store() call ->suspend() before taking q->limits_lock, commit the
   limits without a freeze, then call ->resume().
 - Patch 2 implements them for md with mddev_suspend() and
   mddev_resume().

Known limitation: md_submit_bio() reads the limits in
bio_split_to_limits() before taking active_io, so a bio already there
when the suspend completes can see a mix of old and new limits.
mddev_update_io_opt() has the same window.

Changes since v4:
 - Annotate blk_disk_commit_limits() with __releases(), fixing the
   -Wthread-safety-analysis warnings reported by Sashiko and the kernel
   test robot.
 - Rebased on v7.4-rc1+ (linus/master d74658b96e25); resolved a context
   conflict in blkdev.h with the new ->init_dma_buf_io_ctx() op.

v4: https://lore.kernel.org/linux-raid/ (v4 0/2, 2026-11-12)
v3: https://lore.kernel.org/linux-raid/20261102154847.198472-1-jinpu.wang@ionos.com/
v2: https://lore.kernel.org/linux-raid/e2c36f31-d198-40a7-a18d-156e1fd6fbb2@fygo.io/
v1: https://lore.kernel.org/linux-raid/20260909063029.GC29874@lst.de/T/#t


Jack Wang (2):
  block: suspend bio based disks around queue limits updates
  md: suspend the array instead of freezing the queue for limits updates

 block/blk-integrity.c  | 10 ++++++++--
 block/blk-sysfs.c      | 19 +++++++++++++------
 block/blk.h            | 21 +++++++++++++++++++++
 drivers/md/md.c        | 12 ++++++++++++
 include/linux/blkdev.h |  7 +++++++
 5 files changed, 61 insertions(+), 8 deletions(-)

-- 
2.53.0

