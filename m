Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762809;
	b=zv6HandaU7SaURvOde2T9aUHoQrqoK/bJhbb+fb/9h0NOdKbnH7+FsLb0BKM+eam39kD
	 +KzyEiDMMDRQmoa+icP/LK+Tlx6/m0YgTc678Ex2Xhy+rWXVl4Hi602mk5wem7J6qZwUO
	 4fK4ywtdr7MZigoVeHrrPZcUcKQbeUe0GvH23O/ySO4S/xT/8HyPr9XsOd4Laq0JTEpR7
	 kNc012uHa4MXi6ll3b+fO1Qa5J6HPnQ7y0n5Fwu3rIZF9o9fYhwoUhEyQ1DPt/nvbN8Xp
	 DN/weaYqZUuVeJnwAdsUegWUl8umoKJycSoEYSbgpY5iuSYyIqXoBTDOvacflq4DkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fzxXrxWwj//GgogROYyxBu+jCJzI9RHTvbFxiZsgIqI=;
	b=wZuBGwv9yjkPrAWqPRFKIgiW7sa3dIg16+BGIHBIKHvRekXK2rVt510aHw8TrjwlPBzL
	 YAsiADk0vdHzNenrdpB7VgMd32Dvp8cZGLJZAZisCE11l4CAaHV8vtDTJgI2dm48/QkDE
	 z6+/MvvJydebB1sIKz08GlEpl8L+RN9lDRnZD5MQxsuQZFwLqUyjUGVnNWASAPhn3BtiW
	 vkixqPjqlJyY+Dq/jD5i/H+2Dqxsz0hnr/v/Zw7YiMBLUk8+nfDPwFIBS4ggJNXKLaXkW
	 ehgy82yByv4UptflnfsQ5MoInV+bfv2bpeeatFX39i0RANuVV3Ge7LqHx2W7gb5vTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3zhbRyE;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69FF606A683
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 10:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69FF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3zhbRyE
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so2307722e87.0
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 02:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797762806; x=1798367606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fzxXrxWwj//GgogROYyxBu+jCJzI9RHTvbFxiZsgIqI=;
        b=E3zhbRyEMw6fVlqGLF9gQcHhQRu3hYL1GPo3YcVQ1Y3xJFTohAbfp8ei/gVnYdQaZN
         3RgBKnh1tN7Lo00cjW+jgQ1ykzD5kOwEtnnRrsLDvsCZ66QwTax0IIPfcLBj/pW5msvp
         C5mD/7/xpNq1l6OBKRmxAPXd6SBVlbZxzZZN9vYpc8L8a3Y/auNgPivVCSvag/hUJIP+
         FuD1+TBCTA5Fqqx6MQ1HkKhNj5ucrQcazkVV8lHXk4JMuOvQDy3KjjA/xpvqWCdCpFBG
         X8707FaKiwCgrIlUfWH68iXYdHHO4RJ8ncbYl5Nbfp5GeijoCpY4mK5NknDfWCLfWLRj
         QnKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762806; x=1798367606;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzxXrxWwj//GgogROYyxBu+jCJzI9RHTvbFxiZsgIqI=;
        b=xVPOzGKm1ARX1K8OkH26JNdhPjk5H9ILeHBFaos2CxHcQvM7tpTJqQBlfkCHBKPyIF
         S/Dc0YOTv8ek0hsys65mt1O7QBj3hMkgOc+oX37v/zjjnEQSCSjfeaBnaKRn5NLPcmvt
         4TB5Fs8gLxorve5mhoSTMnbHxGPTsHDP43o0N4jlq5Mxd4tVWeT5Wv3JZGSxzk5JixAN
         gAYzf8rCe6DJ63M3/Engfpk6HGTujm5K7cOf9VQjMZCuZ/Z6QTbpVnSdBgZ1vMwW7RbU
         uhAqcOHxVqUrd+2G5QoHLqiwdXYF6pKux6HLzi4HWsV6dXtk7CSPxENiyNYqYUMiwk6P
         Sd+A==
X-Forwarded-Encrypted: i=1; AL+hErEIDWKVO/ewxWWhPeg9H2gFZCJwV5qPp06YNhAZPD5pWDgQJVZHhWd101HMoEwKpfDqcTDhT7e3N74jzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSljoMHFZH/uyc6e3tVBKqaBDE5kCO0YeDFoSC1Rp4GYSQEIOI
	ZPuTPooopw3BgUKbhijlI7rHfWm2YyBQPdC9PIMaYAyAtaGw9RIgSHrP
X-Gm-Gg: AZFdTZdDbsGcvlADN9VEvgc9PVYJwtQFkWYRnQbLMa5yokbod21JmSqH1sSQemQ11ap
	XSMapVgMVjw5y34kOw9bKXoInQAKh4fBv7gbOJstcppsDTv5wWFJeSGd/LWapSwjYoO3EHJiubS
	8U0rr+uP4rjUE0UpWbY2kLwSmaYDhD67JNj/HRAYEold+o0pGhyOBo2bxzNNM6t32ImV5IXWfAT
	UuEeZi+t36hu8egKw5DTdJ9jSSxiAGEfgeUz3QEVmanlzN2GKtlFZe7iZTxfyii3BTZpgOl6E9A
	/q0zyIz6Bn6lUXxRxUTEKG7VeflYdnm7kjYL8LgKmCbU7LHrSqPnq77qPyCpytcT/v3WRS0E4ZE
	dV1j27vjtTWcAtTOXgqHTeP5MvHPNVFT4EV9RQ0JNyCHUml1U7NWD+mQkoHbUnBZCnrl2CZC/qt
	hCPZn6+aejEdWmHgXBP9gpgrz3ZHkv7owgw/xsH/0n1pR6BerKTEoZcnzt5AFvQGhCCCQOXjpu+
	uyaP8OfTeJRfy9VthQQLxFPEadhCc0PEqAuU7hizW74+qpjkqYMTe6ZqtVQjo++nFnRbLzyP3LT
	/HxZS8HPGBTdz9ZtWNPCUqD3gAWMAVYRvWJ4pmG/eiJ8R0PZl0QJMvdzJ/8z9BYknIs7
X-Received: by 2002:a05:6512:234a:b0:5c5:5377:d98b with SMTP id 2adb3069b0e04-5c580a863ebmr766085e87.21.1797762805599;
        Sun, 20 Dec 2026 02:33:25 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c03f7170b8sm839351fa.38.2026.12.20.02.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:33:24 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com
Cc: dongsheng.yang@linux.dev,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH] rbd: fix a heap OOB read for snapshot names of a format 1 header
Date: Sun, 20 Dec 2026 10:32:17 +0000
Message-Id: <20261220103217.165683-1-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rbd_dev_v1_header_info() re-reads the format 1 header object until it
observes a stable snapshot count, but doesn't do the same for the
length of the snapshot names region.  The ondisk buffer that ends up
being handed off to rbd_header_from_disk() is sized for the count and
names length from the previous iteration, so if the names region grew
between the two reads while the snapshot count happened to stay the
same -- say, because a snapshot was renamed to a longer name in the
meantime -- the memcpy of the names overreads the ondisk allocation:

    snap_names = kmalloc(snap_names_len, GFP_KERNEL);
    ...
    memcpy(snap_names, &ondisk->snaps[snap_count], snap_names_len);

Note that the full-read requirement makes the "names region grew"
case the only possibility on a well-behaved cluster: a header that
shrank produces a short read and the loop bails out with -ENXIO.
A misbehaving OSD can trigger the same overread without any race,
by reporting a snap_names_len larger than the names region it
actually returns for an iteration where the snapshot count matches.

Capture the names length before re-reading the header and re-read
until it is stable, as is already done for the snapshot count.

Reproduced with KASAN (clang build of v7.4-rc7) in QEMU against a
single-node Ceph cluster, with the header object concurrently
rewritten between two names lengths (100 and 300 bytes, the
snapshot count held constant):

    BUG: KASAN: slab-out-of-bounds in rbd_dev_header_info
    Read of size 300 at addr ffff8880012b5e80 by task busybox
    __asan_memcpy+0x29/0x70
    rbd_dev_header_info+0x7b4/0x1240
    rbd_dev_image_probe+0x507/0xa30
    allocated 228-byte region [ffff8880012b5e00, ffff8880012b5ee4)

With this patch, the same setup produces no KASAN reports over
hundreds of map attempts.

Fixes: 4156d998409b ("rbd: separate reading header from decoding it")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..633632584699 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -4869,6 +4869,7 @@ static int rbd_dev_v1_header_info(struct rbd_device *rbd_dev,
 	u32 snap_count = 0;
 	u64 names_size = 0;
 	u32 want_count;
+	u64 want_names_size;
 	int ret;
 
 	/*
@@ -4906,10 +4907,11 @@ static int rbd_dev_v1_header_info(struct rbd_device *rbd_dev,
 			goto out;
 		}
 
-		names_size = le64_to_cpu(ondisk->snap_names_len);
 		want_count = snap_count;
+		want_names_size = names_size;
 		snap_count = le32_to_cpu(ondisk->snap_count);
-	} while (snap_count != want_count);
+		names_size = le64_to_cpu(ondisk->snap_names_len);
+	} while (snap_count != want_count || names_size != want_names_size);
 
 	ret = rbd_header_from_disk(header, ondisk, first_time);
 out:
-- 
2.34.1

