Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307423;
	b=laCGBiu6ywvyA+qpOmw1NNNl/im7B7TbvWBWxcwIWQAxLvHf+I2LwSsrKDB32q3QVwS7
	 wr7fWQWY1ZJEiACoL/3lH547nWDj1NipMBIxZ/l/CEuh13hI7mhYhDzwvlDoBN6oA2JX4
	 aF/GFjQwzJLCV2elsN2iWO8MmEnbAhAIdksunazoByLIqc8S/1fcGtoL8rTq+z4/FSfrd
	 zuiFRPMk5n9CUCDGQWXJXyt3jY4Ucp2yQ0NHZa05AgZwRvcm9h4867m22Vz2Y2SUI8jL7
	 AB58bUEeh1oESsHAYiEXKZOPGmjOh1yYe+6ABlq31iujPhFh60I6lgDSuj2Ulbic4Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=ycoasMa1ef7ostCtr9DMGSYGPAEBC5c51idXPLi2n10=;
	b=2/P4NcluDN91X/rwmcMg5E6yeymobBmWCXw7gDVKeqXFio8SI5O17BVdRo1mH2bJ8LvY
	 gg4ahe4YrGRGw9buGsRXIMoK21ShGog6aVaIUFoSje/TrtBBAzYVdlmJVbX08c0+0NxVJ
	 Jwmc6a8aymfsvLZ0LqOYAAliuYZn5KpThE/vv8gB7FhDVaZQW0WUPPAQx9W04Vlp3hz2f
	 b529e2woWwMZTfMl7gRQDawPpiYUUvQTp7bQlVAc1I98WqGWWAYl7osARxKyZEGaSqpDX
	 9aguEoc31yj5tsijWmHVhB5mk1uuPgGjvPsdztTJa8XyH8N9qSM5bHvxixZthoZeUSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=KRpcCXk2;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D3D606A32D;
	Thu,  3 Dec 2026 14:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D3D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=KRpcCXk2
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgGsS0Cvkz8Xrr9;
	Thu, 03 Dec 2026 22:17:00 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796307420;
	bh=C8Hd+3Ongp7pwiOZNn8zOGO1i2CDLCeTsxp7lsO3gX4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=KRpcCXk2m3mAwQLxuY/033pHdfwWJlYh5y8NPICe9BEk788N91kdhfDTOmy4FbXaz
	 Tm6k0wGgQcKup7w8cyZS9FxuUv+btV4EvJpAkWnKKTs7fzdWxFcL6ps/8RaGCbZaFA
	 91XOm2UpNkBwQCl8Ht5SOdsYxnrDRJq1yZxzRWbziJ+9O47vtu8//ANM2u6GN0J/Co
	 idTC5+aqBi1oJsqaoY5/eK82riyMOc1pEU7+mNyzOKG/GWnhaFfpH4IeLgG+zsBthJ
	 NWEJhMc6VFgxF4zKJXBg8D/qCSbFVvZYC5y817x7qQq17C7PpFCMCod+HCdnhr9EwW
	 uNd7nHzZ4PNoA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6B3EGsW4031349;
	Thu, 3 Dec 2026 22:16:54 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 22:16:57 +0800 (CST)
X-Zmail-TransId: 2afc6b1179d9980-cb504
X-Mailer: Zmail v1.0
Message-ID: <20261203221657429DjpnRAoNdRaLIt10QyJa5@zte.com.cn>
In-Reply-To: <20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn>
References: 20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn
Date: Thu, 3 Dec 2026 22:16:57 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDIvNV0gYmxvY2s6IHBhcnRpdGlvbnM6IGFpeDogYXZvaWQgMzItYml0IHdyYXAgaW4gdGhlIExWIHN0YXJ0IHNlY3Rvcg==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3EGsW4031349
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 22:17:00 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1179DC.000/4jgGsS0Cvkz8Xrr9

From: Shao Mingyin <shao.mingyin@zte.com.cn>

aix_partition() computes the start sector of an LV as

    (i + 1 - lp_ix) * pp_blocks_size + psn_part1

where the first term is an unsigned int and psn_part1 is an int read
from the pvd.  The sum is evaluated in 32-bit arithmetic, so it wraps
when the offset of the LV's first physical partition plus psn_part1
exceeds 2^32 sectors (2 TiB with 512-byte logical blocks).  The LV is
then created at a small, in-range start sector instead of being
ignored.

Keep psn_part1 in u32 and compute the start and the size in sector_t so
that the existing capacity check sees the real values.

Fixes: 6ceea22bbbc8 ("partitions: add aix lvm partition support files")
Cc: stable@kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a 1 MiB
loop-backed disk carrying an AIX LVM image whose first LV uses a
2^31-byte (2^22-sector) physical partition and whose psn_part1 is
37748836.  The computed start is 2^32 + 100 sectors, which 32-bit
arithmetic truncates to 100:

  unpatched                            patched
  loop0p1 start 100, size 1948         no loop0p1

 block/partitions/aix.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/block/partitions/aix.c b/block/partitions/aix.c
index b01b2c62162d..cb74720a8164 100644
--- a/block/partitions/aix.c
+++ b/block/partitions/aix.c
@@ -231,7 +231,7 @@ int aix_partition(struct parsed_partitions *state)
 	}
 	if (pvd) {
 		int numpps = be16_to_cpu(pvd->pp_count);
-		int psn_part1 = be32_to_cpu(pvd->psn_part1);
+		u32 psn_part1 = be32_to_cpu(pvd->psn_part1);
 		int i;
 		int cur_lv_ix = -1;
 		int next_lp_ix = 1;
@@ -270,8 +270,10 @@ int aix_partition(struct parsed_partitions *state)
 			}
 			if (lp_ix == lvip[lv_ix].pps_per_lv) {
 				put_partition(state, lv_ix + 1,
-				  (i + 1 - lp_ix) * pp_blocks_size + psn_part1,
-				  lvip[lv_ix].pps_per_lv * pp_blocks_size);
+				  (sector_t)(i + 1 - lp_ix) * pp_blocks_size +
+				  psn_part1,
+				  (sector_t)lvip[lv_ix].pps_per_lv *
+				  pp_blocks_size);
 				seq_buf_printf(&state->pp_buf, " <%s>\n",
 					       n[lv_ix].name);
 				lvip[lv_ix].lv_is_contiguous = 1;
-- 
2.34.1
