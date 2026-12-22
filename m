Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913321;
	b=FnMijmVqF2y0/CJT1j1Hpcf+whUiRDzfkdCDS0svYJ7ksn2LTnwmjhLCPcYJ4oPT302f
	 3befPORa+QdC/XxOORadGBfWDSKLpqJNYK2287CAY/TskrbduNdbshUZy0Wohwm0JoYyN
	 7JIiO0+gloe5qemeFSICWiJYzjw0CjHCbeR0SrguUz3c8jQN7Xy6WhfEyqGCUgqclLawc
	 6mBiGVrpYCHLyGbMtLXmxB+9eQblg5r+zvI7fjKIm/zePZWKSjIOi67VJF35l8+bUpPhX
	 jTSKb4TdSGvv0K0WRO5P8XWeTrWQjVAy/7j6H/qTgWjVn/FYY+yLR2MwfS0/5YCmaPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:Subject:Content-Language:From:
	 Content-Type:Content-Transfer-Encoding;
	bh=INCjaEJgDrGrCjCEr8c2vmG6rjvXEK7n5dZU1ee02B0=;
	b=G4exFwmNU5sVWu8x02G7SfebBnTeBrN0kyc1rJFsXjYnORoQKyEs3uzYXpUlZYyTfdFm
	 wQQxcxTUeILfumQnw9IFvFzQMQvmDzNp3N7jT3q/P2SX9ONj+Q9A0G5VgGPyh5sV+A0aL
	 uNVVMUfCueQFhXDF8gYsKTGTOzTxSzsmk3BGq+CGmSwnc+o6OGOZp0F2rQ11cWzrfGi17
	 tk2dhuaGIoGTv4oJUpv83EI8aJ78NShallfMwVzr0xLwL/NVRP4OoF48ZJzoet5e8Uv7V
	 JHCWHAH9YjWfLR6eUvno7dmukCLpI5g0cGLe8pI8VaEhXCrjJUOLtBp5agJocMe0D9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nwtjVg1U;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C5A606A68D
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 04:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C5A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nwtjVg1U
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so1005254eec.0
        for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 20:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797913317; x=1798518117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=INCjaEJgDrGrCjCEr8c2vmG6rjvXEK7n5dZU1ee02B0=;
        b=nwtjVg1UuuNaY5oxnZt6xb6bd3m0hSmmeoJMqBO2URSRb917oyHkCUF9bd5rqhlffB
         v+RtnxqDU9qBkAxhxVluMxgGBgrRokgtpltzeUvj7/yRAQYYiAAwa1B3VdVCNiJdJUiW
         T/YbVuAfQ4W4oCMhcP9azeIk4LnJwBj9YTCKxIRM2Xhi7eSq70L6boJt+QLzV9G8M6ia
         2oAsMeWlTwP2aUPcjp5JuswpzU153ays/kSj+q/zpUabHYsART115CjQnxsF5suShJGA
         +QkD6+e1j78eC3eifQCRPnkJq+Vz9ksfo33iZYsUU8ydfJ6bZ/9q5srqvSsNElS3Hj5/
         FGZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913317; x=1798518117;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INCjaEJgDrGrCjCEr8c2vmG6rjvXEK7n5dZU1ee02B0=;
        b=wvQbzzrQHc2J5vqVn1pNzBRlnlIiBWyiCUqBmKWZYDtXydaXXhPYfayArglT9SctVx
         op3eyr+lzR1m+xzX81pQ4xmIMM0oznl42H0IWN3wl4/CGVKfS1Gh7VTyr4vtxBx4hVEY
         OrjkSX4Eo2UdS2l5Agvn2Tc8O/j6r5SIwvt39LLVB5zOSLcBH6ghC51evdpiTP5SQsF9
         ZuhGe7JYuAOIj1sU1uVlbU7wKhHWrUAXECxL9Qx7UDYKyiTKB9Ibe+ueTQIeh7hQgvf0
         KV/JgqjPN4LtLVIbWKesMXDwhoKWcjDG1GGGXKjsN3Ww0WJdBNF0+G8yBOAO1q3xoHmn
         stoQ==
X-Gm-Message-State: AB4q+uFJsv4+OSP5Qp0w32CBtVCqjeFshU/F2axjvQE1rnxrVlmGjJ+l
	vuIvygBR0iSIMAKxHZrOj1w21R/NXdY2xnQvIpYaHS+E5+ugkQKhhuzYDKO62uvLM9L92sjJ48V
	Mu8AR7DU=
X-Gm-Gg: AZFdTZf7f1VhshLrWWc//QiC+MWdTvE1JhApIUL2f+Pj+Glqyu7nS+PBe80qBEEloyp
	JSCnbtLLdMerLDyYg34YAE6fXxCIK8tEPEA8iXinfVMlrjJCpLbHgVcfofXlxiD2NzZU3xzh9Ji
	3AfaLGxLz4qz+iwAmRTRxsP+GZ4kk6dxBenvGZzIQ5Ii3ZcJa9oRLHQFhhm7JOX3vk0zyjokr2R
	nbh59A/A0pgrOyuZWYWx70J4A2ulbzhBhLbltfkQMbkAnEGpoyNwMjgJFPud40LkzWerfaMQlOD
	bmPpzWGRbW/RsqFGi3QR2v2KZX1A/gJXw0QM0/jMcxxml67sYxpGskR+dJC+QJhU1BJ92hVWnvX
	P1T/J5mIm8LR26RWfg4ReUS5It3L1BGIsHmBL3WocioM3QE9kz0hBz1n3ltWZXIsmxLNRFCaW39
	knkZix4zD6C83iEfNT/7hp/v68MT1rRutdpPonfs82vjWen2MnRiuAsov6r+gO55u3RsUkquEgO
	hMFwLvMU6LuPlVsmkx0fFCy57V5AI50tYnNl+9qoswset9RU28/WbeYhBljH+iXDqTbRECBHOEE
	rlX7YFYmQtKxta9yqA6wdnhdvHqQNPu5rhigPa6Ta5SICXAVgEB6g08tUj8T/UNR+N9o5WqD8Mq
	U2eKw2RVPHHPl21/aV+wJbClU0hWh/Tpuoe7rlfnBBkzUt3E65ko0Y9jSGh5ZncIvhgr3WTDERW
	wsbB1hqU+SMud0E7uzqQ==
X-Received: by 2002:a05:7300:6da0:b0:386:a193:9afa with SMTP id 5a478bee46e88-38b27895eefmr1038035eec.11.1797913317087;
        Mon, 21 Dec 2026 20:21:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a39374bsm29934830eec.25.2026.12.21.20.21.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 20:21:56 -0800 (PST)
Message-ID: <23ca0c03-0580-49b4-9902-b24117423ba1@kernel.dk>
Date: Mon, 21 Dec 2026 21:21:55 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: torvalds@linux-foundation.org
Cc: linux-block@vger.kernel.org
Subject: [GIT PULL] block updates for 7.5
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Here are the block updates for 7.5. This pull request contains:

- NVMe updates via Keith:
  - nvme-tcp per-queue sysfs directories, with a configurable io_cpu
    and the queue's socket addresses
  - hwmon alarm notifications on SMART / Health Status events
  - Charge target namespace I/O to a configurable cgroup
  - Report target backend transport errors as path errors
  - Advertise the nvmet-tcp transfer size limit through MDTS
  - nvme-tcp fixes for failed splices, truncated PDUs and network
    namespace address resolution, and limit the direct send path to
    poll queues
  - Target authentication hardening for DH-HMAC-CHAP negotiation and
    key handling, Property Get, TLS-only TCP ports and rdma admin
    queues
  - Various nvmet lifetime and use-after-free fixes for the core, fc,
    rdma, zns, passthru and pci-epf code
  - Fabrics fixes for host reuse, queue count parsing and rdma I/O
    queue teardown
  - Host fixes for physical block sizes that aren't a power of two,
    the ZNS zone append limit, FDP feature decoding, compat submit
    I/O padding and an auth transaction data race
  - Faster nvme-loop I/O queue teardown
  - Quirks for SSSTC CL1 SSDs and the Dell XPS 13 7390
  - Document the multipath sysfs attributes
  - Misc fixes and cleanups

- MD updates via Yu Kuai:
  - Scale the raid5 stripe hash with the stripe cache size
  - Stop arrays with a single RCU grace period
  - Skip raid10 resync when no redundancy can be restored
  - raid5 fixes for bad block handling, reads with two failed
    devices, stripe plug list corruption, write stalls, PPL and
    reshape
  - raid10 fixes for failed reshape setup, resync bio reuse and
    replacement writes
  - Bounds checks for v0.90 metadata, raid1 disk counts and reshape
    state at assembly
  - Fixes for sync work flushing and teardown, sysfs attribute
    lifetime and bitmap resize rollback
  - Misc fixes and cleanups

- Floppy updates via Denis:
  - Fix an out-of-bounds copy for clamped transfers
  - Select the FDC before arming the timeout work
  - Fail the open when revalidation fails
  - Locking fix for rescheduling the timeout
  - clang build fix
  - Dead code removal

- Add storage element depopulation support for zoned devices, with
  block layer management ioctls, sd_zbc support and zloop emulation.

- Add I/O priority recording to blktrace and the bio based
  tracepoints, along with two fixes for the v2 trace format.

- blk-cgroup improvements: skip bio association until a non-root
  blkcg exists, look up the blkg in a single RCU section, and keep
  the lookup hint updated from the I/O path.

- DRBD updates: preparatory cleanups for the DRBD 9 rework, per-object
  log rate limiting, higher socket buffer and resync rate limits, and
  fixes for resize handling and peer-supplied sizes and offsets.

- ublk fixes: don't complete short requests in full, validate the
  result from the server, drain the server's requests before a
  quiesce cancels, don't hang on emulated FUA writes, and never
  complete with BLK_STS_AGAIN.

- ublk length-1 request list optimization, and set BLK_MQ_F_STACKING
  on the tag set.

- Elevator switching: don't request a module for "none", return early
  when nothing changes, and skip the queue quiesce for the default
  elevator.

- Don't take i_rwsem in blkdev_llseek(), as it serialized lseek()
  behind buffered I/O on the device.

- Check request adjacency before the other merge checks.

- blk-mq: use a housekeeping CPU for passthrough requests on isolated
  hctxs, only force NOWAIT for the tag allocation in
  blk_mq_alloc_request_hctx(), and sparse and RCU annotation fixes.

- Add a KUnit test suite for sbitmap, and clear freed pointers.

- Zone write plugging fix for a plug being freed with BIOs still
  queued on it.

- loop fixes: retry short writes, protect geometry changes on a
  claimed device, defer the queue limits clear to a workqueue, and
  only write back the backing file for direct I/O.

- Stop using errno_to_blk_status() in loop and zloop, as -EAGAIN from
  the backing file must not become BLK_STS_AGAIN.

- zloop zone append and zone report consistency fixes.

- null_blk: convert the page stores to XArray, and validate the size,
  zone count and home_node configfs attributes.

- nbd fixes: serialize device start, fail requests stuck on a dead
  socket, clamp the timeout, drop stale partitions on NBD_CLEAR_SOCK,
  and bound the backend sysfs output.

- bcache fixes: use-after-free in the dirty-init and btree check
  thread waits, an out-of-bounds write in bch_data_verify(), bucket
  generation overflow, and superblock read locking.

- mtip32xx surprise removal fixes.

- s390/dasd: restrict discard to virtual FBA devices, and fix two
  memory leaks.

- virtio_blk: restore the cache mode after a device reset, and set up
  the queue locks before finding the virtqueues.

- Partition parsing overflow fixes for the end-of-disk check, aix and
  sun.

- blk-throttle fixes for reading jiffies more than once.

- Require CAP_SYS_ADMIN or CAP_SYS_NICE for promoting a cgroup to the
  RT I/O priority class.

- Clear REQ_POLLED on software-encrypted write bios, as nothing polls
  for them.

- Fix the ordering of the bi_status load in the sync direct I/O path.

- Fix the segment count of a gapped discard on a single-range queue.

- Fix an infinite loop in badblocks for ranges of 2^31 sectors or
  more.

- Fix aoe freeing a device while its work is queued or running.

- Misc cleanups and MAINTAINERS updates

This will conflict with your tree in two places, both against the NVMe
fixes that went into 7.4.

drivers/nvme/host/tcp.c: your tree added the NVME_TCP_Q_TLS_RECORD
queue flag as bit 4, while this pull adds NVME_TCP_Q_IO_CPU_USER and
NVME_TCP_Q_POLLED as bits 4 and 5. The resolution keeps all three and
moves the new ones up:

enum nvme_tcp_queue_flags {
	NVME_TCP_Q_ALLOCATED	= 0,
	NVME_TCP_Q_LIVE		= 1,
	NVME_TCP_Q_POLLING	= 2,
	NVME_TCP_Q_IO_CPU_SET	= 3,
	NVME_TCP_Q_TLS_RECORD	= 4,
	NVME_TCP_Q_IO_CPU_USER	= 5,
	NVME_TCP_Q_POLLED	= 6,
};

drivers/nvme/target/auth.c: your tree parses and stores the DH-CHAP
key offset in nvmet_auth_set_key(), while this pull folds the key
clearing case into the common path under nvmet_config_sem. The
resolved function:

int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
		       bool set_ctrl)
{
	unsigned char key_hash = 0;
	char *dhchap_secret = NULL;
	int offset = 0;

	if (*secret) {
		if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
		    !offset)
			return -EINVAL;
		if (key_hash > 3) {
			pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
				key_hash);
			return -EINVAL;
		}

		dhchap_secret = kstrdup(secret, GFP_KERNEL);
		if (!dhchap_secret)
			return -ENOMEM;
		dhchap_secret = strim(dhchap_secret);
	}

	down_write(&nvmet_config_sem);
	if (set_ctrl) {
		kfree(host->dhchap_ctrl_secret);
		host->dhchap_ctrl_secret = dhchap_secret;
		host->dhchap_ctrl_key_hash = key_hash;
		host->dhchap_ctrl_key_offset = offset;
	} else {
		kfree(host->dhchap_secret);
		host->dhchap_secret = dhchap_secret;
		host->dhchap_key_hash = key_hash;
		host->dhchap_key_offset = offset;
	}
	up_write(&nvmet_config_sem);
	return 0;
}

Please pull!


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/for-7.5/block-20261221

for you to fetch changes up to b4157e095cd34c055d821541deaec9dab2d71209:

  selftests: ublk: test shmem zero copy with NEED_GET_DATA (2026-12-19 14:29:11 -0700)

----------------------------------------------------------------
for-7.5/block-20261221

----------------------------------------------------------------
Aibing Chen (1):
      md/raid1: reject oversized raid_disks values

Akari Tsuyukusa (1):
      rnull: Add license header to Makefile

Alexander Ivanov (1):
      block: fix segment count of a gapped discard on a single-range queue

Andrew Stellman (7):
      nvme-fabrics: limit nr_write_queues and nr_poll_queues when parsing
      nvmet: pci-epf: cap queue IDs to the allocated queues
      nvmet: check Flush data length before skipping write-through flush
      nvmet-auth: reject a reply whose C2 equals C1
      nvmet: require authentication before property get
      nvmet: reject TCP ports with TREQ required and no TLS
      nvmet-rdma: reject inline data on admin queues

Anh Nguyen Hoang (1):
      nbd: use sysfs_emit() in backend_show()

Anuj Gupta (1):
      nvme: return -EOPNOTSUPP for unsupported dma-buf I/O

Bart Van Assche (10):
      aoe: Do not free a device while its work is queued or running
      md/raid5: Fix out-of-bounds access on non-contiguous NUMA nodes
      mtip32xx: initialize svc_wait right after allocating the port
      mtip32xx: don't mark the disk dead in the irq handler
      mtip32xx: abort commands in flight on surprise removal
      sbitmap: Clear alloc_hint and ws pointers after freeing
      block: Fix sparse warnings in blk_op_str()
      block: Fix a sparse warning in str_to_blk_op()
      blk-mq: Fix sparse warnings in block_rq_tag_wait
      blk-mq: Use RCU helpers when accessing q->queue_hw_ctx

Bin Luo (4):
      drbd: shut down remaining device timers on teardown
      nvmet: fix passthru reference lifecycle and locking races
      nbd: serialize nbd_start_device() across config_lock unlock
      ublk: prevent starting a device after deletion begins

Caleb Sander Mateos (1):
      ublk: optimize ublk_queue_cmd_list() for length-1 lists

Cen Zhang (1):
      floppy: select FDC before arming timeout work

Chandradhar Kumar (3):
      md: validate v0.90 superblock disk bounds on load and sync
      md: maintain max_disks for v0.90 arrays in metadata_store and ioctl
      md: enforce max_disks and MD_SB_DISKS in raid_disks and slot sysfs stores

Chen Cheng (1):
      md: identify array and device in metadata write errors

Chen Fan (1):
      bcache: fix use-after-free when waiting for dirty-init threads

Chengyu Liu (1):
      md/bitmap: fix missing_pages restore in resize rollback

Chengyuan He (1):
      nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs

Chris Down (1):
      md/raid10: Prevent data corruption after a rejected backwards reshape

Chris Mason (6):
      nvme-tcp: copy data if splicing it fails
      nvme-tcp: don't splice the header of a PDU with data
      nvme-tcp: stop sending after a truncated PDU
      loop: stop using errno_to_blk_status()
      zloop: stop using errno_to_blk_status()
      ublk: don't complete requests with BLK_STS_AGAIN

Christoph Böhmwalder (7):
      drbd: rename drbd_worker.c to drbd_sender.c
      drbd: modernize the file header comments
      drbd: raise the socket buffer size limits to 128 MiB
      drbd: raise the maximum resync rate to 8 GiB/s
      drbd: replace the drbd_interval bitfields with a type and flags
      drbd: move the packet name table to drbd_strings.c
      drbd: rate limit log messages per object

Christoph Hellwig (1):
      nvme-pci: remove an outdated comment

Chung-Wei Lan (2):
      nvme: log ignored AWUPF once per controller
      nvmet-tcp: use an aligned buffer for the TLS record type

Coly Li (3):
      bcache: fix use-after-free when waiting for btree check threads
      bcache: move dirty-init state private to writeback.c
      bcache: skip cannibalize spinlock on recursive acquire

Corey Hickey (1):
      md/raid10: avoid resync when there is no room for redundancy

Daan De Meyer (1):
      nbd: drop stale partitions on NBD_CLEAR_SOCK

Damien Le Moal (13):
      block: introduce disk_zone_is_offline()
      block: refactor blk_revalidate_disk_zones()
      block: allow dropping all zone write plugs on revalidation
      block: introduce storage element management
      block: add storage element management ioctls
      zloop: fix ordered zone append handling
      zloop: fix zone reporting consistency
      zloop: add storage element emulation
      zloop: add degrade_element control command
      scsi: scsi_proto: refine the definition of storage element health
      scsi: sd_zbc: always revalidate zones for disks supporting head depopulation
      scsi: sd_zbc: define storage element management operations
      scsi: sd: fail read commands to offline zones early

Daniel Wagner (1):
      blk-mq: use a housekeeping CPU for passthrough requests on isolated hctxs

Denis Efremov (Oracle) (5):
      floppy: fail the open when floppy_revalidate() fails
      floppy: take floppy_lock when rescheduling the timeout in queue_rq
      floppy: remove usage_count
      floppy: remove is_alive()
      floppy: fix the message printed by floppy_set_flags()

Diangang Li (1):
      nvme-pci: serialize retry queue deletion with shutdown_lock

Ellen McIntyre (1):
      s390/dasd: fix coding style issues in dasd_fba.c

Fengnan Chang (5):
      blk-crypto: clear REQ_POLLED on software-encrypted write bios
      blk-cgroup: skip bio association until a non-root blkcg is created
      blk-cgroup: unify bio blkg lookup into a single RCU path
      blk-cgroup: update the blkg lookup hint from the I/O path
      block: check request adjacency before blk_rq_merge_ok()

Frank Li (1):
      nvmet: replace chan->device->dev with dmaengine_get_provider_device()

Frédéric Nass (1):
      block: don't take i_rwsem in blkdev_llseek()

Gleb Chesnokov (1):
      nvmet: report backend transport errors as path errors

Gui-Dong Han (1):
      blk-cgroup: document benign race between use_delay and delay_nsec

Guixin Liu (9):
      nvme: define an event bit enum for nvme_ctrl::events
      nvme: define the SMART / Health Status async event subtypes
      nvme-hwmon: notify hwmon alarms on the SMART / Health Status AEN
      nvme: document the per-subsystem iopolicy sysfs attributes
      nvmet: complete the passthru request after applying command effects
      nvmet-auth: reject negotiation when the configured DH group is not offered
      nvmet-auth: require a DH value when a DH group was negotiated
      nvme: document the per-path multipath sysfs attributes
      nvme-auth: fix data race on ctrl->transaction

Haishuang Yan (1):
      virtio_blk: restore the cache mode after a device reset

Hannes Reinecke (1):
      nvme-tcp: use correct network namespace to resolve addresses

Hemanth Selam (1):
      md: bcache: fix typo "idel" in comment

Hristos Nenkov (1):
      md/raid10: Preserve recovery flags on reshape abort

Hungyu Lin (1):
      blk-ioprio: check capabilities before promoting a cgroup to RT

Hyeonjun Hong (1):
      bcache: fix out-of-bounds write in bch_data_verify()

Jack Wang (1):
      md: don't leak MD_CLOSING when array_state write is interrupted

Jens Axboe (4):
      Merge tag 'floppy-for-7.5' of https://github.com/evdenis/linux-floppy into for-7.5/block
      Merge tag 'nvme-7.5-2026-12-10' of git://git.infradead.org/nvme into for-7.5/block
      Merge tag 'md-7.5-20261216' of https://git.kernel.org/pub/scm/linux/kernel/git/mdraid/linux into for-7.5/block
      Merge tag 'nvme-7.5-2026-12-18' of git://git.infradead.org/nvme into for-7.5/block

Jiahao Luo (1):
      nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()

Johannes Thumshirn (7):
      blktrace: zero out blk_io_trace2 pad
      blktrace: fix ftrace record generation for v2 format
      blktrace: add ioprio field to struct blk_io_trace2
      blktrace: pass ioprio to tracing data
      blktrace: record I/O priorities if requested
      blktrace: decode ioprio on ftrace block tracer
      block: add ioprio to the bio based tracepoints

Josef Bacik (3):
      mtip32xx: abort timed out commands of a removed device
      block: keep zone write plugs with plugged BIOs alive
      MAINTAINERS: update my email address

János Szathmáry (1):
      loop: only write back the backing file when direct I/O is used

Kanishka De Silva (1):
      floppy: fix copy_buffer() OOB access due to ignored clamped size

Kenta Akagi (2):
      nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
      nvmet-tcp: advertise a 4 MiB MDTS limit

Konstantin Nikiforov (1):
      md/raid5: complete unsupported discards successfully

Kyuwon Cho (1):
      md: reject inconsistent reshape state during assembly

Lars Ellenberg (4):
      drbd: assume a capable peer for the discard limit before the handshake
      drbd: fix lost bitmap-work wakeup on weakly ordered CPUs
      drbd: resize: do not silently "truncate" the effective size
      drbd: refuse to shrink on resize unless an explicit size is requested

Lee Jones (8):
      nvmet-pci-epf: Handle ring wrap-around in CQ full check
      nvmet-fc: Preserve SG count and handle DMA map failure in alloc_tgt_pgs
      nvmet-fc: Fix use-after-free in nvmet_fc_delete_ctrl()
      nvmet: Free namespace via kfree_rcu_mightsleep()
      nvmet-zns: Release bio before completing zone append request
      nvme-pci: Free quirk list after unregistering PCI driver
      nvmet-pci-epf: Fix deadlock and use-after-free on failed read commands
      nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()

Li Youhong (5):
      md/raid5: use dedicated llist for stripe plug
      md: fix stop_sync_thread() hang on new sync in idle path
      md: use work_busy() to flush sync_work in stop_sync_thread()
      md: fix sync_work vs array teardown races
      nvme: round physical block size down to a power of two

Linmao Li (1):
      drbd: reject out-of-range sizes when draining data

Lucas Jacques (1):
      blk-throttle: read jiffies once in throtl_trim_slice()

Manuel Ebner (1):
      cdrom: fix brackets

Martin George (1):
      nvme-fabrics: avoid reviving a nvme_host on reuse

Mikhail Gavrilenko (1):
      badblocks: fix infinite loop on ranges of 2^31 sectors or more

Ming Lei (11):
      selftests: ublk: complete a striped request with its full length
      ublk: fail READ/WRITE if the result from the server is invalid
      ublk: don't complete a short request in full
      ublk: fail a short zone append
      selftests: ublk: test that a short request isn't completed in full
      ublk: pin ublk char device over the quiesce cancel
      ublk: don't wait for a completed flush data request in STOP_DEV
      ublk: don't skip a completed flush data request in ublk_cancel_cmd()
      ublk: let the cancel helpers take a drained flag
      ublk: drain the requests owned by ublk server before quiesce cancels
      selftests: ublk: test STOP_DEV, QUIESCE_DEV and kill with emulated FUA writes

Miroslav Cimerman (8):
      md/raid5: fix write stalls when a write is queued during a drain
      md/raid5: fix wrong read data on RAID-4/5 with two failed devices
      md/raid5: grow stripe hash table with the size of stripe cache
      md/raid10: don't fail a replacement on a successful resync write
      md: suspend the array before slot_store() removes a device
      md: don't update curr_resync_completed when curr_resync is ACTIVE
      md/raid10: wait for the devices of the write in wait_blocked_dev()
      md/raid5-ppl: flush the member disks for a flush request

Moncef Mechri (1):
      nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390

Nathan Chancellor (2):
      floppy: Avoid unsequenced accesses to jiffies in show_floppy()
      blk-throttle: Avoid unsequenced accesses to jiffies in throtl_schedule_pending_timer()

Nguyen Ngoc Thang (2):
      md: don't ignore bd_link_disk_holder() failure in bind_rdev_to_array()
      nbd: fail requests stuck on a dead socket when timeout is 0

Ni Xiao (1):
      MAINTAINERS: Update Ni Xiao's email address

Nilay Shroff (1):
      nvme-tcp: expose per-queue socket addresses via sysfs

Nilay Vaish (2):
      null_blk: convert the page stores to XArray
      null_blk: stop storing the page index in page->private

Peng Yu (1):
      nvmet: add cgroup_id to charge namespace I/O to a cgroup

Pengpeng Hou (1):
      nvme: handle the compat submit-I/O command without copying tail padding

Peter Graham (2):
      ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
      selftests: ublk: test shmem zero copy with NEED_GET_DATA

Praneeth Balasubramanian (1):
      bcache: hold invalidate_lock while reading the superblock folio

Qiliang Yuan (5):
      block: don't request a module for the none elevator
      block: return early when the elevator doesn't change
      md: wait for a single grace period when stopping an array
      nvme-loop: overlap the grace periods of the I/O queue teardown
      block: skip quiescing the queue for the default elevator

Rosen Penev (1):
      bcache: fix kernel-doc warning on CLOSURE_CALLBACK

Ruozhu Li (1):
      nvmet-rdma: avoid reading the command buffer after reposting it

Sajal Gupta (1):
      md: fix use-after-free in md_attr_store()

Sanan Hasanov (1):
      md: don't allow changing the personality of a failed array

Sandeep Dhavale (1):
      ublk: set BLK_MQ_F_STACKING on tag_set

Saravanan D (2):
      nvme: add per-queue sysfs directories
      nvme-tcp: allow setting per-queue io_cpu through sysfs

Seiji Nishikawa (1):
      nvme-tcp: limit the direct send path to poll queues

Shao Mingyin (10):
      selftests: ublk: propagate recovery worker failures
      selftests: ublk: propagate stress worker failures
      ublk: cancel commits arriving after the quiesce scan
      selftests: ublk: clear reused batch SQE command flags
      partitions: aix: validate the physical partition size exponent
      partitions: sun: calculate partition starts in sector_t
      block: partitions: avoid overflow in the end-of-disk check
      nvme: zns: reject an out-of-range zone append size limit
      nvme: decode the FDP Get Features result as a dword
      selftests: ublk: test that QUIESCE_DEV drains ublk server's requests

Shu Takahashi (Velcore Consulting Inc.) (1):
      nvmet: bound the admin queue size of a Connect

Stephane Thiell (1):
      nvme-rdma: don't free I/O queues before cancelling requests

Tal Zussman (2):
      md: remove ClearPageUptodate() from read_rdev()
      md: free the superblock and bad block pages with __free_page()

Tao Cui (3):
      loop: defer the queue limits clear to a workqueue
      loop: report only the first unsupported-fallocate failure of each mode
      nbd: clamp the timeout before converting it to jiffies

Vasiliy Kovalev (1):
      md/raid5: reject an invalid chunk size when continuing a reshape

Ville Baillie (1):
      loop: retry short writes

Volkan Unal (6):
      s390/dasd: Add device type defines for FBA devices
      s390/dasd: Restrict discard support to virtual DASD devices
      s390/dasd: Make FBA discard support conditional per device
      s390/dasd: Fix memory leak in FBA driver initialization
      s390/dasd: Fix dasd_vol_info_req leak on module unload
      s390/dasd: Fix off-by-one in FBA dump_sense CCW print loop

Wale Zhang (1):
      bcache: reserve a bucket generation for btree node freeing

Wang Yibo (2):
      lib/sbitmap: add KUnit test suite
      lib/sbitmap: test that free() clears alloc_hint and ws

Weidong Wang (1):
      nvmet: read the subsystem pointer before dropping nvmet_config_sem

Weiming Shi (1):
      drbd: keep discarded packet size unsigned

Wentao Liang (1):
      drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure

Yao Sang (2):
      nvmet-auth: lock DH-HMAC-CHAP key clearing
      bcache: avoid freeing resources after device initialization fails

Yehyeong Lee (1):
      drbd: reject an out-of-range offset when decoding a compressed bitmap

Yingjie Wang (7):
      md/raid5: roll back failed PPL disk additions
      md/raid5: preserve active PPL log when removing a replacement
      md: check major_version before indexing super_types[] in analyze_sbs()
      block: move BLK_DEV_MAX_SECTORS to <linux/blkdev.h>
      null_blk: reject device size overflow
      null_blk: reject zone counts that overflow unsigned int
      null_blk: validate the configfs home_node attribute

Yu Kuai (1):
      blk-cgroup: wait for old blkgs to leave queue before disk rebind

Yuho Choi (1):
      virtio_blk: set up the queue locks before finding the virtqueues

Zhao Gongyi (1):
      loop: protect geometry changes in loop_set_status

Zheng Shuhao (1):
      md: skip superblock validation for nonpersistent arrays

Zhenwen Liang (1):
      block: order the bi_status load after the waiter check in __blkdev_direct_IO()

Zhou Minqiang (1):
      md/raid10: fix stale bi_offset in sync_request_write()

incharilla (1):
      md: dont warn about sb update on auto read only arrays

jingtao.liang (1):
      nvmet-rdma: avoid use-after-free in discovery address lookup

shao.mingyin@zte.com.cn (1):
      md/raid1: drop the redundant sysfs_unlink_rdev()

zhanghao (1):
      md/raid5: fix inverted condition in rdev_set_badblocks call

전민식 (1):
      blk-mq: scope the no-sleep requirement in blk_mq_alloc_request_hctx()

 .mailmap                                      |   6 +
 Documentation/ABI/stable/configfs-nvmet       |  24 +-
 Documentation/ABI/stable/sysfs-nvme           |  56 ++
 .../admin-guide/blockdev/zoned_loop.rst       |  36 +-
 Documentation/admin-guide/cgroup-v2.rst       |   3 +
 Documentation/admin-guide/nvme-multipath.rst  |  50 +-
 Documentation/block/ublk.rst                  |   4 +
 Documentation/cdrom/cdrom-standard.rst        |   2 +-
 MAINTAINERS                                   |   7 +-
 block/badblocks.c                             |   6 +-
 block/bfq-cgroup.c                            |   2 +-
 block/blk-cgroup-fc-appid.c                   |   6 +-
 block/blk-cgroup.c                            | 207 ++--
 block/blk-cgroup.h                            |  11 +
 block/blk-core.c                              |   7 +-
 block/blk-crypto-fallback.c                   |   6 +-
 block/blk-ioprio.c                            |  10 +-
 block/blk-merge.c                             |  29 +-
 block/blk-mq.c                                |  99 +-
 block/blk-throttle.c                          |  15 +-
 block/blk-throttle.h                          |   2 +-
 block/blk-zoned.c                             | 459 ++++++++-
 block/blk.h                                   |  15 +-
 block/elevator.c                              |  24 +-
 block/elevator.h                              |   2 +
 block/fops.c                                  |  11 +-
 block/genhd.c                                 |   4 +
 block/ioctl.c                                 |   4 +
 block/partitions/aix.c                        |   6 +-
 block/partitions/core.c                       |   7 +-
 block/partitions/sun.c                        |   6 +-
 drivers/block/aoe/aoeblk.c                    |   8 +-
 drivers/block/aoe/aoecmd.c                    |  15 +-
 drivers/block/aoe/aoedev.c                    |   8 +-
 drivers/block/drbd/Makefile                   |   2 +-
 drivers/block/drbd/drbd_actlog.c              |  16 +-
 drivers/block/drbd/drbd_bitmap.c              |  18 +-
 drivers/block/drbd/drbd_debugfs.c             |   4 +
 drivers/block/drbd/drbd_debugfs.h             |   4 +
 drivers/block/drbd/drbd_int.h                 |  62 +-
 drivers/block/drbd/drbd_interval.c            |   4 +
 drivers/block/drbd/drbd_interval.h            |  55 +-
 drivers/block/drbd/drbd_main.c                | 116 +--
 drivers/block/drbd/drbd_nl.c                  |  47 +-
 drivers/block/drbd/drbd_polymorph_printk.h    | 256 +++--
 drivers/block/drbd/drbd_proc.c                |  10 +-
 drivers/block/drbd/drbd_protocol.h            |   4 +
 drivers/block/drbd/drbd_receiver.c            |  91 +-
 drivers/block/drbd/drbd_req.c                 |  40 +-
 drivers/block/drbd/drbd_req.h                 |  12 +-
 .../drbd/{drbd_worker.c => drbd_sender.c}     |  42 +-
 drivers/block/drbd/drbd_state.c               |  15 +-
 drivers/block/drbd/drbd_strings.c             | 138 ++-
 drivers/block/drbd/drbd_strings.h             |  27 +-
 drivers/block/drbd/drbd_vli.h                 |  12 +-
 drivers/block/floppy.c                        |  68 +-
 drivers/block/loop.c                          | 276 +++--
 drivers/block/mtip32xx/mtip32xx.c             |  95 +-
 drivers/block/mtip32xx/mtip32xx.h             |  10 +-
 drivers/block/nbd.c                           |  36 +-
 drivers/block/null_blk/main.c                 | 145 +--
 drivers/block/null_blk/null_blk.h             |   4 +-
 drivers/block/null_blk/zoned.c                |   8 +-
 drivers/block/rnull/Makefile                  |   1 +
 drivers/block/ublk_drv.c                      | 316 +++---
 drivers/block/virtio_blk.c                    |  13 +-
 drivers/block/zloop.c                         | 948 ++++++++++++++++--
 drivers/md/bcache/alloc.c                     |   7 +-
 drivers/md/bcache/btree.c                     |  72 +-
 drivers/md/bcache/btree.h                     |  19 -
 drivers/md/bcache/debug.c                     |   8 +
 drivers/md/bcache/request.c                   |   3 +-
 drivers/md/bcache/super.c                     |  19 +-
 drivers/md/bcache/writeback.c                 |  52 +-
 drivers/md/bcache/writeback.h                 |  19 -
 drivers/md/dm-raid.c                          |   7 +
 drivers/md/md-bitmap.c                        |   2 +-
 drivers/md/md.c                               | 265 ++++-
 drivers/md/raid1.c                            |  19 +-
 drivers/md/raid10.c                           |  18 +-
 drivers/md/raid5-log.h                        |   3 -
 drivers/md/raid5-ppl.c                        |  21 +-
 drivers/md/raid5.c                            | 169 +++-
 drivers/md/raid5.h                            |  19 +-
 drivers/nvme/host/auth.c                      |   3 +-
 drivers/nvme/host/core.c                      |  75 +-
 drivers/nvme/host/fabrics.c                   |  15 +-
 drivers/nvme/host/hwmon.c                     |  37 +
 drivers/nvme/host/ioctl.c                     |   8 +-
 drivers/nvme/host/nvme.h                      |  50 +-
 drivers/nvme/host/pci.c                       |  38 +-
 drivers/nvme/host/rdma.c                      |  16 +-
 drivers/nvme/host/sysfs.c                     | 101 +-
 drivers/nvme/host/tcp.c                       | 317 +++++-
 drivers/nvme/host/zns.c                       |   4 +-
 drivers/nvme/target/auth.c                    |  43 +-
 drivers/nvme/target/configfs.c                |  49 +-
 drivers/nvme/target/core.c                    | 209 +++-
 drivers/nvme/target/fabrics-cmd-auth.c        |  36 +-
 drivers/nvme/target/fabrics-cmd.c             |  13 +
 drivers/nvme/target/fc.c                      |  35 +-
 drivers/nvme/target/io-cmd-bdev.c             |  10 +-
 drivers/nvme/target/io-cmd-file.c             |  10 +-
 drivers/nvme/target/loop.c                    |   5 +-
 drivers/nvme/target/nvmet.h                   | 117 ++-
 drivers/nvme/target/passthru.c                |  78 +-
 drivers/nvme/target/pci-epf.c                 |  20 +-
 drivers/nvme/target/rdma.c                    |  29 +-
 drivers/nvme/target/tcp.c                     |  60 +-
 drivers/nvme/target/zns.c                     |  13 +-
 drivers/s390/block/dasd_eckd.c                |   1 +
 drivers/s390/block/dasd_fba.c                 |  87 +-
 drivers/s390/block/dasd_int.h                 |   1 -
 drivers/scsi/sd.c                             |  23 +-
 drivers/scsi/sd.h                             |   5 +
 drivers/scsi/sd_zbc.c                         | 524 +++++++++-
 include/linux/blkdev.h                        |  70 ++
 include/linux/blktrace_api.h                  |   1 +
 include/linux/nvme.h                          |  12 +-
 include/linux/sbitmap.h                       |   2 +
 include/scsi/scsi_proto.h                     |   6 +-
 include/trace/events/block.h                  |  52 +-
 include/uapi/linux/blktrace_api.h             |  10 +-
 include/uapi/linux/blkzoned.h                 | 106 ++
 include/uapi/linux/drbd.h                     |  12 +-
 include/uapi/linux/drbd_limits.h              |  12 +-
 include/uapi/linux/fs.h                       |   1 +
 include/uapi/linux/ublk_cmd.h                 |  10 +-
 kernel/trace/blktrace.c                       | 119 ++-
 lib/Kconfig.debug                             |  13 +
 lib/sbitmap.c                                 |  15 +-
 lib/tests/Makefile                            |   1 +
 lib/tests/sbitmap_kunit.c                     | 383 +++++++
 tools/testing/selftests/ublk/Makefile         |   4 +
 tools/testing/selftests/ublk/batch.c          |   1 +
 tools/testing/selftests/ublk/stripe.c         |   5 +-
 tools/testing/selftests/ublk/test_common.sh   |  34 +-
 tools/testing/selftests/ublk/test_loop_09.sh  | 294 ++++++
 .../testing/selftests/ublk/test_recover_01.sh |  20 +-
 .../testing/selftests/ublk/test_recover_02.sh |  20 +-
 .../testing/selftests/ublk/test_recover_03.sh |  20 +-
 .../testing/selftests/ublk/test_recover_04.sh |  14 +-
 .../testing/selftests/ublk/test_recover_05.sh |  83 ++
 .../testing/selftests/ublk/test_recover_06.sh | 128 +++
 .../testing/selftests/ublk/test_shmemzc_05.sh | 132 +++
 .../testing/selftests/ublk/test_stress_01.sh  |   9 +-
 .../testing/selftests/ublk/test_stress_02.sh  |   9 +-
 .../testing/selftests/ublk/test_stress_03.sh  |  23 +-
 .../testing/selftests/ublk/test_stress_04.sh  |  23 +-
 .../testing/selftests/ublk/test_stress_05.sh  |  28 +-
 .../testing/selftests/ublk/test_stress_06.sh  |  15 +-
 .../testing/selftests/ublk/test_stress_07.sh  |  15 +-
 .../testing/selftests/ublk/test_stress_08.sh  |  10 +-
 .../testing/selftests/ublk/test_stress_09.sh  |  10 +-
 .../selftests/ublk/ublk_cancel_ready.c        | 462 ++++++++-
 155 files changed, 7308 insertions(+), 1682 deletions(-)
 rename drivers/block/drbd/{drbd_worker.c => drbd_sender.c} (98%)
 create mode 100644 lib/tests/sbitmap_kunit.c
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh
 create mode 100755 tools/testing/selftests/ublk/test_recover_05.sh
 create mode 100755 tools/testing/selftests/ublk/test_recover_06.sh
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh

-- 
Jens Axboe

