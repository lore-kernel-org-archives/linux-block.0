Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880744;
	b=h6XD2xExwp0Dz+j7MR8Uw7VXWRc1ctVrhRLq39t2mHjHrNfV/DA4lPg+VZAjvDDApFsR
	 Xlq4K7zetrsz4ejLA9pD79YBtbwGlWlo6fCVJ6fl3IPXwIlyvBnlwsXY7cAuztyWT8rdw
	 fT40fhIo069JHFrcdO27pfezrz22kxyXKQxCGizjZrJCDZm3r0ilVXGNm2SoB/Cn5PgI+
	 n+SdwcesXwxkIVGVf3lYMQNhbBUvNwptif5/seB9tSORB1DSwbjGG9bwlRMb9hqXOz3T/
	 l162MPpBHGowziFLMgcYEW0BExGFGQGeJervCbWOCP/m2pzuHCYuVVeNLhcwsSPTdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUW8GNzh9p88rplQ3ga0AWvwlHWSdXPy/5AdpkOsqXo=;
	b=4uZS7umN1goDPQQsko47HDuVa+TPzrzoKoUTvNPjCU4rbwnN3mAbrv/FRxqiDPc1tJRb
	 1eEep9b6YERjfti/5ZDIjmHdntAZlB7mVisH1s7tqIsC6l1GRtwUyue8tC47tuKoAmPH/
	 WWasK5gX+K7YbzXsxVCFNJrS0XISNr7ccRmZUM8D0kQVnAt6A+vBfReJqZfhzcpBkoxhx
	 hiFJVcg9U1RDC2rlXbEJY5qStahkG4u8AOnLrS3twWMOx9jak+zojhZL6TerT9bcKAhMg
	 Gbw7SEZQHhay7zqyOagyJWsa55QefCAcboXUuZpgIEidMlJCLXE5rGFtGJguYbo3xsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV9o0Ar2;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A031606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 05:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A031606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV9o0Ar2
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5adf7eacdso594381c88.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 21:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880743; x=1797485543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUW8GNzh9p88rplQ3ga0AWvwlHWSdXPy/5AdpkOsqXo=;
        b=kV9o0Ar22AxSC1AL4Qd9JyixOSXE+dRbVL3iP6iwUMDX+7Yg5+02pKL5l6YPKAY+O1
         XVRqvbygRuPO75Km7LZtYJ4FSdji3Am996Xt6OlPzjInHnmEKBm9zpnEwmIW6rPv5+1h
         tWVT1A3bRghS/PFFz0UsjKKDMZS/vJVUzpi19HY8+fs4XkmR30QhqC8ehXIxbyAvxzHr
         i1OzfGfuP40sFbFtLZi8jyL5lPX0x7UrHUL8lfdRtm+npL0d0Hrjbmjh46+seDuhZVnp
         dOwsNthxdbXUl0WLlQOV0fnoCvUBii/aJpCPt+xKeVHrVDJhaf7VUX9FQclgpzYanzGq
         ABWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880743; x=1797485543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUW8GNzh9p88rplQ3ga0AWvwlHWSdXPy/5AdpkOsqXo=;
        b=03dfnCgeXxreBpB5ZJboEb71QJzzt6gZGWj5hLtMMfnbN4NB75ZoZIpr4phFTnait+
         Uiz/UK66aWguLoLUUyplS79W0j3q0knSIa1okaS7PioOP5PPEap2XsG3U/LLxtT5zH3o
         eugvAtj02su02UoeU6o/Yk100yoJRvhJeKjsADF4ecbIf6M/hfBNJgwz+63sDUW4vWVn
         ZDr+vb3uLHUovaLAvvvVz2M5tyABQtJePmzs+n63gnKVWps6hFmAQxDaMyyop0fBq4YC
         tnrbQlZ3/F9vUBk7Pgjpx+NVlQTSYuoBVmwX9AMmm0SUJW5kubeq8QtBrwKwPCAjzGwz
         KR4w==
X-Forwarded-Encrypted: i=1; AL+hErFWhhkTmUmOmiSCDrAhLi3CqFpugPWjfQlZuqfex40bPaym9CJI8Lah8GoJHLcBmjXJ6WNgiryQked+GA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ky1eboli2FbDa/cC4TlSdTwNOpnJwcKG/YPlvjjIebTtE/IGZ
	J0nfUaHi7sHLuBhPfsUcxkkUhBSjqfw57AM5ym/ol4Z0DteIiOVcB3VW2QoOTfzU
X-Gm-Gg: AZFdTZf/HBBLeRxpoTAWHa38a0wd3AY51vhpLIYcOXMGnubqBkNYqxaRVx4dlDNSswP
	0QV2LGogMIqd7vs3A3beMEXkmcU2Gwy3loW/uPkybRQ9tztKtqRRomU96DauBhooEpDzLLfnmmW
	vR+0SXEz7GkDBNROapwbaUUJHvxL01WLV7naK1r3hO5XV0E5navQQEEycdXoFL+/fDGPfFS4EEJ
	FlIvZZp/5jPDo2D99eFYAyzmR4gnrPXX7/vNjyJw85YlUkwllZZ218XRb9wL6NqpPRM7+vwzk2w
	+Esm4VevIbpMWJ4yglIFUBrDWAv7FG0kMO3Y2PD54/egVQw3Fznph/qlmRvPaPtthhx0CB1LtXm
	8igI8oFpXKvXNXMHh/YNvzJeNfXGGZmegiloeO4cEyPGibtEgddgewkfkOjYOC2REisZsezbcZz
	LuUSi9LsVSJpI8h8t5ngp+bbVhJEqG/MNz4za/aQRffNZyyn29HI7TFeskKJl8ZzbDJ6k3uoV3U
	KmvtE2wlyT2KB9deUe+DUCkw1ri+Jn0/hVfwxsJ91g7z1bg6L5XqHgNnNec2TLO3dP2vxYOKEur
	DjWaZUcBY6pDbMWG0ymOc+0N9k54rlnlE84lfRM=
X-Received: by 2002:a05:7022:b04b:10b0:1b5:dd7e:40b5 with SMTP id a92af1059eb24-1b5fe846258mr4296555c88.27.1796880743396;
        Wed, 09 Dec 2026 21:32:23 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm17789743c88.3.2026.12.09.21.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:32:23 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org,
	Priyanka Mani <priyankamani2100@gmail.com>
Subject: [PATCH] zloop: fix NULL pointer dereference when restoring a device
Date: Thu, 10 Dec 2026 05:31:58 +0000
Message-ID: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Commit bdfc6433b2d9 ("zloop: print device that had errors") prefixed the
error messages in zloop_update_seq_zone() with the disk name, using
zlo->disk->part0. However, zloop_update_seq_zone() is also called from
zloop_init_zone() while adding a device, which happens before
blk_mq_alloc_disk() sets zlo->disk.

So when an existing sequential zone file is rejected while restoring a
device, e.g. because it is larger than the zone capacity or its size is
not aligned to the block size, printing the error message dereferences
the NULL zlo->disk instead of failing the add operation with -EINVAL:

  KASAN: null-ptr-deref in range [0x0000000000000080-0x0000000000000087]
  RIP: 0010:zloop_update_seq_zone+0x4d0/0x5e0
  Call Trace:
   zloop_init_zone+0x56b/0x9f0
   zloop_ctl_add+0x92a/0x16b0
   zloop_ctl_write+0x234/0x9c0
   vfs_write+0x1ef/0x10f0
   ksys_write+0xf9/0x1d0
   do_syscall_64+0xfc/0x5f0

This is easily hit by re-adding a device with a smaller zone_capacity_mb
than the one used when its zones were written.

The disk name is always "zloop<id>", so print the prefix using zlo->id,
which is valid at any time. This keeps the messages unchanged.

Fixes: bdfc6433b2d9 ("zloop: print device that had errors")
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 drivers/block/zloop.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 96666742523b..7bedd9268bd0 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -318,23 +318,22 @@ static int zloop_update_seq_zone(struct zloop_device *zlo, unsigned int zone_no)
 
 	ret = vfs_getattr(&zone->file->f_path, &stat, STATX_SIZE, 0);
 	if (ret < 0) {
-		pr_err("%pg: Failed to get zone %u file stat (err=%d)\n",
-		       zlo->disk->part0, zone_no, ret);
+		pr_err("zloop%u: Failed to get zone %u file stat (err=%d)\n",
+		       zlo->id, zone_no, ret);
 		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return ret;
 	}
 
 	file_sectors = stat.size >> SECTOR_SHIFT;
 	if (file_sectors > zlo->zone_capacity) {
-		pr_err("%pg: Zone %u file too large (%llu sectors > %llu)\n",
-		       zlo->disk->part0, zone_no, file_sectors,
-		       zlo->zone_capacity);
+		pr_err("zloop%u: Zone %u file too large (%llu sectors > %llu)\n",
+		       zlo->id, zone_no, file_sectors, zlo->zone_capacity);
 		return -EINVAL;
 	}
 
 	if (!IS_ALIGNED(stat.size, zlo->block_size)) {
-		pr_err("%pg: Zone %u file size (%llu) not aligned to block size %u\n",
-		       zlo->disk->part0, zone_no, stat.size, zlo->block_size);
+		pr_err("zloop%u: Zone %u file size (%llu) not aligned to block size %u\n",
+		       zlo->id, zone_no, stat.size, zlo->block_size);
 		return -EINVAL;
 	}
 
-- 
2.43.0

