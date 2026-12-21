Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839348;
	b=0ePbufhN2z3Uh0UMLRkNUUgr7XqZWC4KhgfB/GtUYtpctSLmWf4UzdsRETABbFkW9fQt
	 xwWHH5Nr6TtQMbLI8lovIulKYPw66L5CAPPiqSOIzM0Hpn/NaLzSmPYAV05NtvlIIo+lL
	 jP7lLCWNh2WAWeWL9gKz/a4RYocMIkOQtCN8ksQIKiCT/Yk6l7ruOjMFzH2/K79vOpNG6
	 NGrOe7qTKyx85ZtxH2CvtCX7v2KVtsS2jXpj3rDNzAd6QdtNd/fWmmcVk5ua2V9vocM/n
	 Cf0yqY5xUIpL2YoGVpFxdzL4OOvGswXQEQUmNvtvKps7u5X+kyGLEtbUgIxZ/Udcd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
	b=MmGixx89n1eiH5RsrwpDdRbDYliH33VZz4Sf3AbWo4xAYnWUOpp91KyBoRtj4L6Qfcrn
	 bSWKx1GdhIaQiLdLrT2FgfjLntjrAx5Pf5O4UzToHaOfttZPb8WAi6Zu0dSOsvtI8AC/C
	 0ndjAhCBsUEr5WG42iyNFv+2ERXSmWhjNVNsnQzCj2VkwRWVVILRgXnhLqUkbpHyP9MIz
	 +roEQt5RBzVN+fPYd+WBOf/93ixi4pU5N93EjdZKnsrW2SudE8JxD6vMd/gvyuwBsJtCy
	 +3ApnnT8NCTS6H+Rm/YoyYAmYiVaxwHQ1cT0C/Laxf+2DsPsoVDFJzvOalYuRUhnGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfmLT3iH;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F25606A31A
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 07:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfmLT3iH
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd69954c755so3035650a12.3
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 23:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839348; x=1798444148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
        b=nfmLT3iHehNm1PgCZ5UzWlCEiFoMn+whoMGRm66g08BTWb8YThT3My/Jv+hNNFPHgk
         0avpCE5qfTBUPx/8OCPYGIaBp5J9/6JN1CJfeSvdEtQP9D3zem+LNy0z9S0TZK8Qo7Ru
         HJK8gq3Mmd1x5Ysr/DtBo8p8UzW/sUJ2LkWTYC7uoAJGx9u/QhfEzD9j1eMxVKqIGlP1
         Iq2O62+6gFf/R3thNrbuhxoq8t8airsw9AuHYf7B0WdOTvMjTYmNWsJtl4r3bHRAzyh/
         uVJzs+Z3UlSV2cxtMR+ZTBbqScTd1LxSg+rJ/+OouC3olX4w4/HYtbJxEpuQcRReAv7z
         CUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839348; x=1798444148;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
        b=Os0FpcFP3r4oVYOEnR2g6ip3YK5BZ9voYCW0GVYxvtRZ2eKrkRCmoe0k74Lww1I0Z7
         sgEwQgiAUdeCIQKTGSTpL1agaarpDfrhlcy5cmzeWO4jRXBagtgifgD/DLUn9RBwzzz7
         FoYuWiFTrnaUfZ5egzsLW5syazw0h8f2k1nsSyN7mcsCJx+IaxRLPHVxklPcXmAiH71f
         4DypYPUKP6rP58nKeb0/iQC7R3emWNatIQg6xxwWl72zxoRnVbcG4wymd6KzdEgsYyix
         sBHrde0UKOioagLf3vgdJQf2Z4IMOQVHNaxzEud3nGson73gnpe0b0LUbsN9eK2Te7Ue
         guYw==
X-Forwarded-Encrypted: i=1; AL+hErGL5WznwwZycm5qZyXh5tlvch1kPDrg9FlHb4DBOZ24uM/iUEEE43WKePw1foy5p+QmNp/N4NTHZb9e7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLWQ9uc2PWOnQERArWoNpb234OR+jV1jX8QUpuSrSAbjOtNsrL
	kOEVC2WwNKpupesZWjar0MWYO6qHuvA82JnNWjrZZ9OMjcvh42HfGEXq
X-Gm-Gg: AZFdTZdO4OTwJ7vhQc73dEfvnTX1yoCGWtb8idcycILcfk/fm1V7VpBiqUzad/iH13S
	DHxqKf34KnhUtSSHebKWHsmTQmf2SN7sqb28g3FxhRGFkC2pIla5SBBiVjM4JGugQ6QA/ahjos1
	XhwhweYi0aLgsxKME3GUIJzyyFK8+MDxVyV3Adl/EJdhQdlz1F1pGGu+SdiKmLPOtxSjqBdnLj6
	6DaB8fKHOFmTUpOy7hETe1vf2v0klckMqS+JkHwHIbOVxgxZDU9oyMF2yKKgmax7bWlP6sBf6vj
	BjNL32AgZLIz6sM3UTkTS8X5fKQyY348a8nCq0NAMbwf2/2EvnvSfgG0wp//xUuMTzvfDUFWE2k
	MLu5ycha78vh5Kd8qjdNWKltfA/0G6JZkWCj4TyW6vgC6lVVdk6hXf43k7RDZsMgt0iosmu0M8V
	jY3c+yPGNgtVIkze02A53YWwJTXJjRk8wlsWfnjBcrie/M8zj2KB/GBtFXpFzIGpRZ080BOwGyT
	qEPJKDMioETMS/5j6IIF8hcl4UGYNGXd40moAQ2EmUx+VFSRMYi8vYzbvBOsamjjXMyqOaqcUdM
	3SAZ8F/SOHqy/MQU+G6rqLR78pv8clVffsFA6hwvEo4pcNzY6uR1snIhlE22/sIQ4SES3Q5j/og
	Al4zPGAP6A16wf+1wr3Eu/5mt74zn1HAQ/TPvYleRpSWwUag=
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id 98e67ed59e1d1-3b9b69225e1mr4842736a91.46.1797839347597;
        Sun, 20 Dec 2026 23:49:07 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:07 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v4 1/2] block: move BLK_DEV_MAX_SECTORS to blkdev.h
Date: Mon, 21 Dec 2026 15:47:56 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-1-da6a7fdf7897@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
References: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

BLK_DEV_MAX_SECTORS is defined in the private block/blk.h header. The Rust
block abstraction needs this device-capacity limit through its generated
bindings so rnull can reject sizes that set_capacity() would clamp.

Move the existing definition to include/linux/blkdev.h, making the macro
available to users of the public block-device header. Its value and all
existing C uses remain unchanged.

Link: https://lore.kernel.org/all/179758821666.3884985.13618926476705991402.b4-review@b4/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 block/blk.h            | 1 -
 include/linux/blkdev.h | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..13fa24aa05ea 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -23,7 +23,6 @@ struct elv_change_ctx;
  */
 #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
 
-#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
 #define	BLK_MIN_SEGMENT_SIZE	4096
 
 /* Max future timer expiry for timeouts */
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..3acdcb895394 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -58,6 +58,8 @@ extern const struct class block_class;
 #define DISK_MAX_PARTS			256
 #define DISK_NAME_LEN			32
 
+#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
+
 #define PARTITION_META_INFO_VOLNAMELTH	64
 /*
  * Enough for the string representation of any kind of UUID plus NULL.

-- 
2.43.0

