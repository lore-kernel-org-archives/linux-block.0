Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790940;
	b=1zzsUCQJgzp0fKCC5ZiLs/lTbljf7pC9O2vmTZ4kHcrOv3eMrM8OAMXHhx4P1qEWaR0U
	 3FP8OXCkMGXHYRYFxnBgwhBnc7xK1KeVjgMyGCZAmmD8vnZkJ0KBXZusyd9ZztEmDBxfJ
	 ef00uyf62a8XmxJxlPgSHAn53kgHjAlJc8CvJMhWg4K0wmjAKrxw1t2rm5yAXVeM2w0nT
	 yJry/hnRqRqeMkJh6NdDddvV3dCSEJY9KfG9MuvB8X8bQM1fMkHabtKgaMG7E/9b60vdz
	 rHW3efKxT4NeDuK5TwbJtYSoqbiN9XRgHmD/An3GOiaNfbP+VprhJwdai2SsOJOKHRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E9Hr/ALPdIX/tzWbp531OUbmoNlYWf3KOZhlLwwF78M=;
	b=RtRRQZTJ2BBVHToKuyc031za/RIFOYFKCA3CKMQfrK/WETM1A4C8aD3VFnNT9DA/uhXu
	 QYaoqimgPaZorMSs8hMY9Y0tdjVM7wdIVDpkdZ3naAqY9ui86cpyFDLc5fuQlgcYYMNYa
	 A8h4Cu2+DRUlMlt+UPhDkD2qP//bHM1weXehLkljhHkKUl2LNsjhMqpgKMqjv2MccZpni
	 SOFtdeq8I+3fbrizTyhR5ladwYJp63ydmXdwzfN1I9e9EQIdqjmiWQm+R3OCpmoRwHkdE
	 nbv/PDRJ0ggQ9wBhj7dVkbft87pvuqQW7nB2cYFHRvZ6+KLKSO7MFA9BxiBEy5O1Zlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x+i3/ZdB";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F3B606A31F
	for <linux-block@vger.kernel.org>; Fri,  1 Jan 2027 08:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+i3/ZdB
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5729714a91.1
        for <linux-block@vger.kernel.org>; Fri, 01 Jan 2027 00:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790939; x=1799395739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9Hr/ALPdIX/tzWbp531OUbmoNlYWf3KOZhlLwwF78M=;
        b=x+i3/ZdB5hKD21YupMWEw7XYoPHZFJs1EY+G4avErgz9CWkPKrOtJAwrvHraZeXGD7
         RN0hRyySp6iyNaQR5NBnko8x5PwSI5ACXH+xn83Khj3Bb5Ni9Sa/SoVS5rOF5i0Oa9J/
         f2uXLS9zZPDRHEqGioBzqKMbJBUqHauSNGNtGInqnpxuinFozX41SqdZaKMNivKzdhda
         kp3aN1UTf41gwsq8lUVsHHuOg32L6RsPIA6+1aIEY0UqLPkY6uv/+cNV/8Bi+ZWuosRg
         L4iDReiQEHuy+ZjVKX9ytIojvTVtbinu/GOPRI4t8HmLBh2DZvuZ4fIdIM58MHNHiWmf
         IStQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790939; x=1799395739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9Hr/ALPdIX/tzWbp531OUbmoNlYWf3KOZhlLwwF78M=;
        b=DVtCqoZ97kcD8aKmEGWMMowWPNR0HzVHcxtq8USbb3TxUTzPIdmB6gv2lD/pvYxgoj
         gpKPDdmQQZW/fdUxxtOTx5+w5n8cjytwe9H3KJW7ys/YfpogqvR41h6o6ssGYwff2J4H
         GXPJMaR1oCKznImTeyjvMdIGKYgtkfpCAWfsgJA7i0OOJ81DwlwD38U4LGSX7jI0bWBa
         iZhF7u0KlnUiiTx0NOcGyHfij5WUsdb7Wv089ZkFGm0FO/5DiFR6ylakvNHzE3/mmx70
         EJjh8FM0g5Wfuw0c8AZgm6lrwNmtMytYWM4QbWT3/et4FNW+5Pfn+M8gIwnGSgbuCamr
         o52w==
X-Gm-Message-State: AB4q+uGXoeIVFaNAjzTeMdEIi1+KLcrtK0zv3Kt2CmqLX6Xu67LtwfTu
	gLpoGzfnERdG/WT7Iv6zh/DxVDf5Q/kAoJocFcu71qKP21/cIuCtWefh
X-Gm-Gg: AZFdTZcMfGEGtUNsZt5RkV4V95Pe2Hd61O1u8dG+pEEwUpLq5TVqatB6HHGeAi6AcJn
	BGxork6lI66Pl1EBIUtwpLjwzyf381cwyH7oDhb9razv2IJj8Ru8cHdC9vLKdKDTN0YBcY+oziD
	h6aWtqYwOCxbpQNKDV3LaPx1a3guLp5AukPo1MKzgqSdhDqKEw0SxSoElSzHEMkruYxq7RMnVhL
	HJ1LGz/w85/IMbC7UlnbsWwOMcTZM4skyd7QeLaO0GYTnHaze1guXzLmCmla3riSl5V3URKgPfr
	L8V0SzKVhi6QVfeZjojtc4HnQj8SMs5G9IaJ+Ls7LqGMLnZVRW+lrrQ/5QSc2vRm4vKQgnzfLVC
	goGHHsqcuS3fbMa2fe2kcFkSqx66z9OC0oKAx/VFbBxcH/ZHWHs6SsCes6K2b3fii93qwAlluEu
	OMw3D1h5Fu7taa6o7lDFNZMZf8dFfXxAvr6+oux+NI8yVGtBVdA2m5shLN4+X9QI3D8Wt+si/pr
	7E8UxFxXTMShfxkldNUljo1AWLBVsTsXOr0TIP4U35Qcj4mcpni4j6/nN7GQFpf0EUkd6hcIC+A
	OBFgVe92cJS2RfDVSMtm39GOattqVcF+l6fxZ1+U8ZHppOJVB9KTS7u1tyOmYKYbyJ64j1KTFJd
	fbt+U9D0a+OBF/XCxDWjcAOtooPKXUuP7UXPF1Wo+Lt/6Rkd7Zyjj0oyK2AJAY2FRl6MCDWqtVY
	vNtmGCgHNPdKkvnhS2Zb+2
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr24388093a91.30.1798790939307;
        Fri, 01 Jan 2027 00:08:59 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.tail6a36e7.ts.net (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 41be03b00d2f7-ce4a091b852sm7303169a12.1.2027.01.01.00.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:08:58 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	linux-kernel@vger.kernel.org,
	Yun Zhou <yun.zhou@windriver.com>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Eren Chou <manbing3@gmail.com>,
	syzbot+dd764a450d93885d847f@syzkaller.appspotmail.com
Subject: [PATCH] nbd: call sk_set_memalloc() outside of tx_lock on reconnect
Date: Fri,  1 Jan 2027 16:08:41 +0800
Message-ID: <20270101080842.180698-1-manbing3@gmail.com>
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

lockdep reports a possible circular locking dependency when uhid adds
a HID device after nbd has reconnected:

  kernfs_rwsem --> kernfs_iattr_rwsem --> fs_reclaim
    --> q_usage_counter(io) --> elevator_lock --> set->srcu
    --> cmd->lock --> nsock->tx_lock --> cpu_hotplug_lock
    --> cpuhp_state_mutex --> kernfs_rwsem

The nsock->tx_lock --> cpu_hotplug_lock link comes from
nbd_genl_reconnect_sock_cb(), which calls sk_set_memalloc() on the new
socket with tx_lock held. sk_set_memalloc() does static_branch_inc(),
and static_key_slow_inc() takes cpus_read_lock().

Call sk_set_memalloc() before tx_lock, once a dead connection has been
found. nbd_start_device() already calls it without tx_lock. The caller
holds config_lock, and only this function clears ->dead on an existing
connection, so the socket is always installed and no undo is needed.

Fixes: b7aa3d39385d ("nbd: add a reconfigure netlink command")
Reported-by: syzbot+dd764a450d93885d847f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dd764a450d93885d847f
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Tested in QEMU with CONFIG_PROVE_LOCKING=y using a C reproducer that
    connects nbd, breaks the sockets, reconnects via NBD_CMD_RECONFIGURE
    and creates a uhid device. The lockdep report reproduces without the
    patch; with it, "reconnected socket" is still printed and no report
    appears.
    
    Tested on top of 818bebeb63dd.

 drivers/block/nbd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf008..15e75bd627f9 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1369,12 +1369,18 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 		if (!nsock->dead)
 			continue;
 
+		/*
+		 * This takes cpu_hotplug_lock, so it must not nest inside
+		 * tx_lock.  config_lock keeps nsock->dead set until we
+		 * clear it below, so @sock is always installed.
+		 */
+		sk_set_memalloc(sock->sk);
+
 		mutex_lock(&nsock->tx_lock);
 		if (!nsock->dead) {
 			mutex_unlock(&nsock->tx_lock);
 			continue;
 		}
-		sk_set_memalloc(sock->sk);
 		if (nbd->tag_set.timeout)
 			sock->sk->sk_sndtimeo = nbd->tag_set.timeout;
 		atomic_inc(&config->recv_threads);

base-commit: 818bebeb63dd6bf5f4e07e145f6cdbace520a34c
-- 
2.43.0

