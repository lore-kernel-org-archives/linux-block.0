Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888965;
	b=lHdDXqSP466tuxS93BNf5MHYPMPZ1bOkemCC+LRLI6jW4iNXbvHEtyaZ3KI3tDK8jSJL
	 cDNbBeNKheVk5yt9OtmwvTTT7EqRqVXClj60JvWV+72AGxn+wTLexhEoW7WRFkE/zx+2H
	 yqkKryBasIixJ8Pg6UkBe2+vfU9SIH45lkosUhnrDFQaltf7aT8XYi9v4wyxqO2RgVAxX
	 +mn1i4onMeSIbvAJDaCOG/lmuqpZC6NTuNnJO4G2L+lYUNrv3oriWBSvQ9H3Uud0vzcqC
	 dC2Rz+SlVJlYXtnuB3HfwgNk4cT45N5oy/bPyNj8L9RgeuvDyTC9JAEm207v1Y32V0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888965;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lx5eUd1hoD3sAf6Nx4FXzoq/7dYWALUQfrCzPPLB2DI=;
	b=oe2YkDSuGBohVYU3qDo2XRk1ePRDkkexoEjwa0N677t9H1nTk8hFqsd+FOEGNgdqzkdO
	 xxOEGFWMM1QEnqxGHMgnkxFfRU6gcRXBEqpTsiu7zNcwujsac0AHTktxboj2KlYfCdJv5
	 N8LJt+yoyFtc4u6gFTnXSD3WveeAd9wxfId9dLAOuOxfkT0u3H+bDGdPc9jTsJ6ogJkWq
	 cWyOsHOuVZTM0cbFTHyXJ/rxop0Ut/OHJHURStVYz/jEhwQFHeI0X5uL6BH7InUMOENpQ
	 efQetPExxRXURSwgR6MsDaW3HS3J6qjmLV/WsnwQa8VChCyfimZTYQLsOKCwJ35ZzMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTI7VMM8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27205606A32E;
	Thu, 10 Dec 2026 07:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTI7VMM8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796888964;
	b=s9+xNzw1j4Tx13xVicbCVyt3Db81FPfCCzu47/zKVjHtJs9jqckxupGkYkY3fWHrIzsE
	 b28SUZkFq3b5uUXMPq5EWPJ+htAZuevzpk3JTvYTR0wKBgpD9uqUaz6hiWycs1tiWtQDy
	 q8I0vz249YcvSUSv+pqvV7W1zc7XO8mlahzx1xKGuOEfOxnH2Vf/HG/6wwa6Yi+ZIz8M/
	 vct9I4a2kcfa0BK4wqTsPdmAnurLixs4cJ/i+Nal7O52aYa5yjm/bvd3Q/G2WuZCp/ZKK
	 XpMgcl/kJWTWubBq1ZvhbXkLLPiXXI4ZUeJ2qIjVkjlN2mVb293yrmi+j5OlKWfbWjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888964;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lx5eUd1hoD3sAf6Nx4FXzoq/7dYWALUQfrCzPPLB2DI=;
	b=wUbVepOw0OvAKenIA8hXZ161LMnS1SXfsF0dFj0J9uwr7xVJc2vp4YWlGJzBortT7SRV
	 iTeNEAL9krc46XPQZLzYvIG/CbhQrPFGTa0qp6TiYO+viwAQXznX1uzOe4K/pE6w5ewqY
	 p8LynE7JblU7vsvCTgNxGZR2rq88TOATVO4ak3zuGkMmLJaH2bayqQj7Gf7yozVb2Lz58
	 pCfszZnDF47+cVhPZxxyhR7ZTRQ+EeFOHnSKBnOpmZllP2b4Lt5mvarcvELpfVxis0Ziu
	 pc3S2/BMl2MEcUHltTiMtyep/nP5M0n6PrpH8GfY+IAEKDfMlpTSX6+UsaPy6pg7xBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 130711F00936;
	Thu, 10 Dec 2026 07:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888964;
	bh=lx5eUd1hoD3sAf6Nx4FXzoq/7dYWALUQfrCzPPLB2DI=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=dTI7VMM8n+3qTk9yeiIR/zHr69n2ZKqSEXUNvI6/aCCRRBpDjLwEVqFjpI2WT5WZ5
	 zjZ6xzttlWrt5cQnbsCUI2qfc3Wg0Q+sXcULeVFQlFrN+/rYx9k9vankCjD0hmqYMV
	 c+5HkqDIIA6wXs8w4Upap0zy3h9fhzGTNcdKxSiDQScbj6LEzJp5XFk367x6A6/jvO
	 gQGZwQYPQCGK+dVoPtS2GsOQem/A9a/VR9dAdSsJSIkQpl9uDzmbqd17BvZNAxnYkq
	 j9jO8xOxv3QpAhkiBgNlUb5cOeRQOIY3uwWaeA5Gbhm+ieLKf1w542KGpgtVwoNcFU
	 X52XrHnna4DBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 941AD51E54;
	Thu, 10 Dec 2026 07:49:23 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 nbd@other.debian.org, linux-kernel@vger.kernel.org
Subject: [PATCH] nbd: serialize nbd_start_device() across config_lock
 unlock
Date: Thu, 10 Dec 2026 15:49:22 +0800
Message-ID: <20261210074922.526-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796888962; l=4761;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=edafk9QFro5W8Uik2CeX5aZGQ1J0zETAAgViH7yat9g=;
 b=FOLRtTdE3QDhBWseq0p3TJKVeNAljepXVZCYGHoXI8rye0howvcEJZ5sHvLRt/rmnBsKm51oC
 ZxpdjWM8nybDi+RS1kj0MfcnKUEN1kyKfYtw2cQt4SIg9pEM/lYJGpo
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

2. While config_lock is dropped, concurrent NBD_SET_SOCK (after
   NBD_CLEAR_SOCK resets task_setup) or NBD_SET_FLAGS can change
   num_connections or clear NBD_FLAG_CAN_MULTI_CONN, bypassing the
   multi-connection validation check.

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
re-acquiring config_lock, re-check NBD_FLAG_CAN_MULTI_CONN and abort
with -ESHUTDOWN if a netlink-bound device was disconnected in the
meantime.  Also clear nbd->pid on device_create_file() failure.

Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/block/nbd.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a7ed..433bc5115647 100644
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
@@ -1514,27 +1515,34 @@ static int nbd_start_device(struct nbd_device *nbd)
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
 	if (num_connections > 1 &&
 	    !(config->flags & NBD_FLAG_CAN_MULTI_CONN)) {
-		dev_err(disk_to_dev(nbd->disk), "server does not support multiple connections per device.\n");
+		dev_err(disk_to_dev(nbd->disk),
+			"server does not support multiple connections per device.\n");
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
+	if (bound && (!test_bit(NBD_RT_BOUND, &config->runtime_flags) ||
+		      nbd_disconnected(config)))
+		return -ESHUTDOWN;
+	if (num_connections > 1 &&
+	    !(config->flags & NBD_FLAG_CAN_MULTI_CONN)) {
+		dev_err(disk_to_dev(nbd->disk),
+			"server does not support multiple connections per device.\n");
+		return -EINVAL;
 	}
 
 	nbd->pid = task_pid_nr(current);
@@ -1544,6 +1552,7 @@ retry:
 	error = device_create_file(disk_to_dev(nbd->disk), &pid_attr);
 	if (error) {
 		dev_err(disk_to_dev(nbd->disk), "device_create_file failed for pid!\n");
+		nbd->pid = 0;
 		return error;
 	}
 	set_bit(NBD_RT_HAS_PID_FILE, &config->runtime_flags);
-- 
2.43.0



