Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219235;
	b=trn74GtRn8QK0nBal7c0H9w11SSPe/6+u4HTzUfkELSg5Wr1gYaAcoSgQRehL2YGAflk
	 iLfUGRjinxWoR1t04HsTyQ59kS3/sSiEhyT23OzWsjfZXARyICnXgdxNMXS2WPrggWn1l
	 QhcCuRFN+Di21vUS/NzeZat7NqU2gUFniTFpvJ2aZM+rfXtYNUzqFKjRg23DcQENx3Tmq
	 tyOF1DdhdVBZ+aVJuVP4SGteL9ejrCqdkbpDqxs+ZOcgfW5oiEauy3oszb4Sk579AU5V7
	 odye+Xi+4aJ1RyUCKpdEbMgB+TI9GbJdxsSfgewBrgxBfP7QOQXlmnygCSXGiIW7LFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219235;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=o1IY7ClUQkIw+lzh8dc6SqhDc9nXuakD8fqGMSi7hps=;
	b=pLjQwvk7wBRUMNyq17TpWI1BqC8woUykhlOV0n2terhLYrDZgpLQfd0FcLv58moBVZX/
	 ANpCH5qO0aYozYUc3GttwZ2NfDCpYTg/Hq3nodgK3bMasn/yzuIRrOvbztiPPrIMtMcCx
	 Sm46ds+ExUYVCmK+kq+sH0xKhjU8S1sRnLz/dijenhE/Ww4yfTO3/PzUvFEDFpfafiCFJ
	 4XNKZQk7KfbVPlOBjGvxGpbAXGgmmJb7Paa0XmDE5Eu0IcypTQ2uRx4ce5X6xtBXXjIzE
	 5dPQUJUr+wNMKQp61DFWvOEu7+Ci30o68IaJi3G+jSY9A+8RXdJondK6ZhiCbisrenw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU2pl87I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5C8606A31D;
	Mon, 14 Dec 2026 03:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU2pl87I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797219235;
	b=ZZGb1J1YsPiY1iBFaTom0ToE3Kx6uvviorULsINm3ctqmoVbGOiTOTYp/AzhwFIFJYWQ
	 sFnDduinBGBx8GPMzW4bXsU2aBkT4uCscfjw7HU3smxx4U7yzdwVTnVH/A/qGWNaZivvf
	 ieBoQ7HFnOk50Wmyw0X/Sz+f+j6xBeQdD+ojxonwaHCTy52p2VfpSEHtOmp0Mt9M56LNl
	 YJRaf9IESV0UH0YXgzqd/ho1eIbcLCn1sj/8jcDsJ7yzDBWpSBmZhP1x6jxhbXV+8n5MR
	 ZaejJE4a5egL6V7o+ZyGc+uDDmeXBADb+p/CKbfm6l3JltFVL5GAh32h1zd+WuVEd4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219235;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=o1IY7ClUQkIw+lzh8dc6SqhDc9nXuakD8fqGMSi7hps=;
	b=OVdSYZpdksklYjf4KqcUAK9l8ynfxweEGudU0CUQSAYVQCInxVfO+/u5YnLDPNGzomdm
	 KObdkvE9QL7VHheOUeFAv+T6F8G0j+tUln7WiQBLg6uDptNNOJbbgdp6XQDaJS3fdSt2u
	 Ft5VEgfBMfQPAgeqx43jieYPxhORc8Vl0IGm1XYUaReDMNNA5uyutn5umYKG1nLIu+3qv
	 ZFVih+h53fkd/ssLF9QNFMzT+HfB1dUPffmPP6rDbEVgdXYge64UaXs78zvsmdZPjs/mK
	 ZS/sRvNIkiXfkDQsIoKwmfhDALgHnsOXwi0gNKNuLRS28VfnK0G/IfP5PpcL7hzs31w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 235F01F01563;
	Mon, 14 Dec 2026 03:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219235;
	bh=o1IY7ClUQkIw+lzh8dc6SqhDc9nXuakD8fqGMSi7hps=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=PU2pl87IYiOx6ECcxnfKCAZGyrjkHtRnU/aeHi93U636eW17Cv/juVJTSrjhuQKVd
	 8Z1t5felk3OypCB86yAxU6eYw4xElZY0E3nB1me40r399MCus5urimcGJezG69qZxW
	 Bz8sGjEknxU4flTW/4EO4QxHONjITLvjgVSmUsTtdWVKyOX/jF/SHP8cVzuTPjQHfE
	 qzCSCLpqhwV7+it60PA5PdLFtmVL50nlaAU8gLlmWwruS4ZT1L8xyo31V7JGyg/jcm
	 ibxYwDfnnBP+wLdSkbC2p0Pi/J0UFMzxr98/fylwaSJM2e2Sgmo8lRiks7CUwr+Ktv
	 HuVQpoeMcwz7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 72C09538C6;
	Mon, 14 Dec 2026 03:33:54 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 nbd@other.debian.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] nbd: serialize nbd_start_device() across config_lock
 unlock
Date: Mon, 14 Dec 2026 11:33:53 +0800
Message-ID: <20261214033353.481-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797219233; l=4435;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=iAoFXfTxtUJT+9f6Dk3oszta5/JYRlvV+4puKpLVlos=;
 b=muRpj+aFBSp+s6YDGmcqnlqHI3a/dIr4zX9rQMNvr7ZgCBnnPvkQm23HcU+35w8rc1yA0DIcu
 uHyclNnhlBpCd+tocP72XWitlp5Aqj6Vj4jUqobLU82gqfbJqrQzyJe
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Commit 8b428f42f3ed ("nbd: fix lockdep deadlock warning") started
releasing nbd->config_lock around blk_mq_update_nr_hw_queues() inside
nbd_start_device() to avoid a lockdep dependency with disk->open_mutex.
However, none of the preconditions validated before dropping config_lock
are protected or re-checked once config_lock is re-acquired:

1. Two concurrent NBD_DO_IT ioctls both observe nbd->pid == 0 before
   dropping config_lock.  After the first caller sets nbd->pid, creates
   the sysfs pid attribute, and spawns recv_work, the second caller
   re-acquires config_lock, overwrites nbd->pid with its own PID, and
   calls device_create_file(&pid_attr), triggering a sysfs_warn_dup()
   warning ("sysfs: cannot create duplicate filename '.../nbd0/pid'")
   and returning -EEXIST with nbd->pid corrupted (or spawning duplicate
   recv_work workers when CONFIG_SYSFS=n).

2. While config_lock is dropped, a concurrent NBD_SET_SOCK (after
   NBD_CLEAR_SOCK resets task_setup) can change num_connections,
   bypassing the multi-connection validation check.

3. For netlink-created devices (nbd_genl_connect()), a concurrent
   disconnect while config_lock is dropped can clear NBD_RT_BOUND and
   shut down the sockets, yet nbd_start_device() still succeeds and
   nbd_genl_connect() sets NBD_RT_HAS_CONFIG_REF and leaks a config
   reference.

Introduce NBD_RT_STARTING in config->runtime_flags and set it while
config_lock is released in nbd_start_device().  Reject concurrent
nbd_start_device() and nbd_add_socket() calls with -EBUSY while
NBD_RT_STARTING is set, so num_connections cannot change across the
unlock window and the retry loop is no longer needed.  After
re-acquiring config_lock, abort with -ESHUTDOWN if a netlink-bound
device was disconnected in the meantime.  Also clear nbd->pid on
device_create_file() failure.

Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Drop the redundant post-unlock NBD_FLAG_CAN_MULTI_CONN re-check and
  leave the existing multi-connection dev_err() line untouched, as
  suggested by Josef Bacik.
 drivers/block/nbd.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index f213ccd69463..b391b4c15822 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -85,6 +85,7 @@ struct link_dead_args {
 #define NBD_RT_BOUND			5
 #define NBD_RT_DISCONNECT_ON_CLOSE	6
 #define NBD_RT_HAS_BACKEND_FILE		7
+#define NBD_RT_STARTING			8
 
 #define NBD_DESTROY_ON_DISCONNECT	0
 #define NBD_DISCONNECT_REQUESTED	1
@@ -1287,7 +1288,7 @@ static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 	if (arg > INT_MAX)
 		return -EINVAL;
 
-	if (nbd->pid) {
+	if (nbd->pid || test_bit(NBD_RT_STARTING, &config->runtime_flags)) {
 		dev_err(disk_to_dev(nbd->disk),
 			"Cannot add socket to a running device\n");
 		return -EBUSY;
@@ -1514,9 +1515,10 @@ static int nbd_start_device(struct nbd_device *nbd)
 {
 	struct nbd_config *config = nbd->config;
 	int num_connections = config->num_connections;
+	bool bound = test_bit(NBD_RT_BOUND, &config->runtime_flags);
 	int error = 0, i;
 
-	if (nbd->pid)
+	if (nbd->pid || test_bit(NBD_RT_STARTING, &config->runtime_flags))
 		return -EBUSY;
 	if (!config->socks)
 		return -EINVAL;
@@ -1526,16 +1528,15 @@ static int nbd_start_device(struct nbd_device *nbd)
 		return -EINVAL;
 	}
 
-retry:
+	set_bit(NBD_RT_STARTING, &config->runtime_flags);
 	mutex_unlock(&nbd->config_lock);
 	blk_mq_update_nr_hw_queues(&nbd->tag_set, num_connections);
 	mutex_lock(&nbd->config_lock);
+	clear_bit(NBD_RT_STARTING, &config->runtime_flags);
 
-	/* if another code path updated nr_hw_queues, retry until succeed */
-	if (num_connections != config->num_connections) {
-		num_connections = config->num_connections;
-		goto retry;
-	}
+	if (bound && (!test_bit(NBD_RT_BOUND, &config->runtime_flags) ||
+		      nbd_disconnected(config)))
+		return -ESHUTDOWN;
 
 	nbd->pid = task_pid_nr(current);
 
@@ -1544,6 +1545,7 @@ retry:
 	error = device_create_file(disk_to_dev(nbd->disk), &pid_attr);
 	if (error) {
 		dev_err(disk_to_dev(nbd->disk), "device_create_file failed for pid!\n");
+		nbd->pid = 0;
 		return error;
 	}
 	set_bit(NBD_RT_HAS_PID_FILE, &config->runtime_flags);
-- 
2.43.0



