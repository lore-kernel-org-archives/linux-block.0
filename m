Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683296;
	b=rMSW1ED0gLI26Jpan5HeiYLfrQIkB3qlaXKb51X+ukgSHaiR58lTE54oesLqtsJGOf5R
	 /gJxDWEt5XJg6bAEyHoliyNjR/bMTFF6GnzJKMV33wWUzZCzFSw1AbIr7e5V71043csK/
	 xOBn4paJIzY3SUELAITRsMqcktu46Zf25jsQ97hKeAN1pKJ43fCdRGwy3QXi4aE1tkH+K
	 3LLyyD0gkZ3SDGk3lNzwVaIFBiy39HtL6YRivhaAn/JHGLgYdVJ+9WF/wtXVTZkFrEeEC
	 oDVUg3IYIUFj1PVxNrOVGroSCQE9+WdfNvFmsSLyb0xACUY35K715666LUCMgimSkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:Subject:Content-Language:From:
	 Content-Type:Content-Transfer-Encoding;
	bh=tnu8pWpF9w+1fXWATaxfRgdY+TmUKuoGNazxN4zJ944=;
	b=k1yBuHIVuOg83Mm9F94V/Q3e7gNHybvZfONd0krDTUnQBCsSrq4mxKCtdN+CrdFTFkqx
	 eZz+NsYmAUkyQ5hcGHLEAl50BpQ/2zSMs/9WanfW30np2GWrjccQJky0d6mfXNnPzCWDX
	 wts3oltsyPeWGdnfEK4/tnzl9/Wp8Rk7SYUtC+9v6Nqq+MJxxx7EnrRLlOWNhaYhK8Gz0
	 EKwfCSgDu6TsNU6/YXSuFD6GV7pgqs5QCXFOLOw3+iZf7fE9FevYLf+ZjtXj16BTszUdl
	 LsdSmBmWjkoamhGk1f43ux1PBIzysRqbERgH30mR+xuqSOAxDY4TkHabZ+m4Yx523hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YJit1uD9;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A665606A696
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 02:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A665606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YJit1uD9
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14451661eec.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 18:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798683295; x=1799288095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tnu8pWpF9w+1fXWATaxfRgdY+TmUKuoGNazxN4zJ944=;
        b=YJit1uD96M00XgJLbjzMd9W0hc9TXElAH8W923m6PRVTMVaCxLGQf9BXuslGA3w1iJ
         pAmtntdvGEucXL/YLY7iDdIah2xe2zlw6T5VA+KKrnI0TY4O/9nk7kC2tq41a9o0WPPt
         hrFRjmMCdGOMdyE9Uki3HF6QajLYPgnpLJVrBB68AKuOW2jhJUpZs70Dqnsv2AkRbind
         IHrAfCcD/jPK/ImThVvr90eHpT+eYpEaXphEWIJZ5RFVl9HY2HEwf9PKtGyMVC3nwnkw
         T0I2wjCnD3shRKX4RVYA7twRT/PYGe/7BVSpxezySblkTLGlYybA+GZSacD3dKy3kHAy
         77yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683295; x=1799288095;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tnu8pWpF9w+1fXWATaxfRgdY+TmUKuoGNazxN4zJ944=;
        b=WyhS84zxK91HQlUFr21pvCuXq9RGSf49OEa9PdfYkNSsNS5ChT2h+Tah6tK9nf38oE
         F4YbgQuPmaJammWplWQNvyknpG0KG9hVcMZMCNgDs/VEmtJQEqgHQP+CLZXUBCJktmTI
         1FGW0W88A8wydAlnHJqUBMa7X2d/CcKNZZ5yGT9HVqsUYle7qwRddVtERkxaj5RFhFqM
         +kN/Pah9r4TOpW5YmU2DewADgf2mxN60MTk1/J2kxUNbWNmRxdCX62kkfDXlPww1UMSk
         1bbBVGxbkfHm+xX4KzbKJ7uATjEAU3QiLXdAg75NAspYaTVEVB+1qpZAh1+eucAXkP/4
         QQtg==
X-Gm-Message-State: AB4q+uER18VC69OIiGQFgD7Jrq018bWWPW1FrYgbTk4VrGbwqnfbyrQ6
	Q1LKjM8azJNJaHbXjdVIpXpnSpKwL1B6gs1ojL4WhQ7tdAqzKvb5Zh4VHb0bhrdyk2rlBZ7Cby+
	LrluE738=
X-Gm-Gg: AZFdTZcRpnj5RVbxstUe906oxNbZ1RYlTjv2s5xfHNaNHrQ6CLzfZd1t6qDx+CqUd9s
	W6FoC/GDMdTqSdD7VNXSWF1ET5w+9oquU57HwcRAoOK1KTRKcp6Z5/Dskr03zWT0GPKl+0Ksw6j
	W4wkoB1aZrp8T0r54Vigbsn7Y72Uw91pBbXV3s2IF0LOGs+tN1tBlxjOLodY+7UHHpje5gK+CA6
	EaFvvr0qJJHQaWQ/OR4GgxIBBMLQrY4JRljVQuUStHm/Lv+9jWC3WPPwZmCJtrLnpnD1nIVXBwD
	u0oDFlEutxUmP/M8h7nRUUB2PVD7mcFEEIM100nkl6QlgeiCqgIsEQteJJutaecRB89wC4DDGXA
	w+i/6ofPr3lve7I91LGCQfnwVbJ+hTQgnFeK9uael7SRyxN57NppppRJHNDch4IWz+/40OHUMr6
	2BlWmYoZGIwAXrQKKHUuNsYPnp8zg5WS9/laU3JLaQiWc7QmbbFEk4bwczeAqGg/MhQx/xcNCWf
	EzzEib9lkgiTJczSl4YXltdRwUFowNUvZrOUAsjW/FLDvDOplDbqybjW3PXAsqkaB6hatjxPTnY
	wFPHoVKf+olZd6uiyWiQI68bZhvFWlaYHQ2HBSwVtsL2nYZqDMbtpXszpFc63bQKqeqm9t6FIej
	nmxgaECtNpaDvPdK4LD072Iqgu/xUBdMy3L642cixsMMDoXkbVNbIMHm9Ew4x3p+hHc4Wkzz8
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr40219984eec.17.1798683295028;
        Wed, 30 Dec 2026 18:14:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm63224872eec.2.2026.12.30.18.14.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 18:14:54 -0800 (PST)
Message-ID: <c7f38b3f-4d81-45ce-a41f-232a8b173019@kernel.dk>
Date: Wed, 30 Dec 2026 19:14:53 -0700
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
Subject: [GIT PULL] block fixes for 7.5-rc1
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

block fixes for this week. This pull request contains:

- Zoned fixes: don't merge zone management commands, reject writes
  past the zone capacity before plugging the zone, handle a failed
  zone write when the request fails rather than when the bio ends, and
  fix the zone capacity helper for a smaller last zone.

- BFQ fixes: unlink a queue from the old group's position tree when
  it moves, don't take the queue lock under the scheduler lock when
  scheduling a dispatch, and serialize the debug stats with the
  scheduler lock.

- Release the driver tags of all requests the driver didn't take, as
  holding on to them can stall a queue that shares tags.

- Order the request deadline before the in-flight state, as the
  timeout scan could otherwise time out a freshly started request.

- Preserve nr_requests and async_depth across nr_hw_queues updates.

- Release the freeze lockdep maps before the freeze state can change.

- Unlock rq_qos_mutex before dropping the bdev reference in the
  blk-cgroup config path, as the put can free the queue.

- Sync the bdev before taking open_mutex for a partition scan, so a
  slow writeback doesn't stall other openers.

- Cap the wbt boost for throttled buffered writers when there's recent
  read activity.

- Reject max_sectors_kb values that overflow when converted to
  sectors.

- null_blk fixes: don't sleep in ->poll, reject an invalid blocksize
  and a too small max_sectors, keep each copy within one logical
  block, and clamp cache flush and discard chunks to a page.

- drbd fixes: free the old resync plan after an RCU grace period, and
  don't sleep under RCU or touch a detached disk after fencing.

- Fix an amiflop regression with multiple drives.

- t10-pi ref tag remap deduplication

- __counted_by annotation for the independent access ranges

Please pull!


The following changes since commit 204d9a62039b78714199e4e77b03d07618af1f3e:

  Merge tag 'liveupdate-v7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux (2026-12-22 12:43:44 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.5-20261230

for you to fetch changes up to 062843af5ed098ee4487524c0646c9d0257354f6:

  drbd: do not sleep under RCU or touch a detached disk after fencing (2026-12-30 11:36:48 -0700)

----------------------------------------------------------------
block-7.5-20261230

----------------------------------------------------------------
Bart Van Assche (1):
      blk-cgroup: Unlock bdev->bd_queue->rq_qos_mutex before put

Bin Luo (1):
      null_blk: clamp cache flush and discard chunks to PAGE_SIZE

Brahmajit Das (1):
      block: release freeze lockdep maps before the freeze state can change

Caleb Sander Mateos (1):
      block/t10-pi: deduplicate blk_reftag_remap_{prepare,complete}()

Chen Liming (2):
      null_blk: reject invalid blocksize in configfs
      block: reject max_sectors_kb values that overflow

Chung-Wei Lan (1):
      null_blk: keep each copy within one logical block

Damien Le Moal (1):
      block: prevent merging of zone management commands

Daniel Palmer (1):
      amiflop: Fix regression with multiple drives

David Dreschner (1):
      blk-mq: release driver tags of requests that were not dispatched

Dmitry Antipov (1):
      block: ia-ranges: annotate flexible array member with __counted_by()

Dom Huh (1):
      blk-mq: order rq->deadline before publishing MQ_RQ_IN_FLIGHT

Haoli Zhang (1):
      block, bfq: serialize debug stats with scheduler lock

Julian Sun (1):
      block: pre-sync bdev outside disk->open_mutex before partition scan

Li RongQing (1):
      drbd: free the old resync plan after an RCU grace period

Miroslav Cimerman (3):
      block: fix the zone capacity helper for a smaller last zone
      block: reject writes past the zone capacity before plugging the zone
      block: handle zone write plug errors when the bio fails

Muness Castle (1):
      blk-mq-sched: preserve nr_requests and async_depth across nr_hw_queues updates

Sasha Levin (4):
      blk-mq: don't skip a run without delay in blk_mq_delay_run_hw_queues()
      block, bfq: don't take queue_lock under bfqd->lock in bfq_schedule_dispatch()
      null_blk: don't sleep in ->poll
      drbd: do not sleep under RCU or touch a detached disk after fencing

Weiming Shi (1):
      block, bfq: unlink bfqq from old group position tree on move

Xing Ma (1):
      blk-wbt: cap wb_recent_wait() boost to wb_normal under close_io()

zengwenzheng (1):
      null_blk: Reject max_sectors smaller than a page or logical block

 block/bfq-cgroup.c              |  5 +++
 block/bfq-iosched.c             | 70 ++++++++-----------------------
 block/blk-cgroup.c              |  2 +-
 block/blk-mq-sched.c            |  9 ++--
 block/blk-mq-sched.h            |  8 +---
 block/blk-mq.c                  | 60 ++++++++++++++++++---------
 block/blk-sysfs.c               |  4 ++
 block/blk-wbt.c                 | 26 ++++++------
 block/blk-zoned.c               | 56 ++++++++++++++++++++++---
 block/blk.h                     | 23 ++++++-----
 block/elevator.c                | 18 +++++++-
 block/elevator.h                |  2 +
 block/genhd.c                   | 19 +++++++--
 block/t10-pi.c                  | 73 +++++++++------------------------
 drivers/block/amiflop.c         |  2 +-
 drivers/block/drbd/drbd_nl.c    |  2 +-
 drivers/block/drbd/drbd_state.c | 31 ++++++++++++--
 drivers/block/null_blk/main.c   | 63 +++++++++++++++++++++-------
 include/linux/blk_types.h       | 19 +++++++++
 include/linux/blkdev.h          | 10 ++---
 20 files changed, 306 insertions(+), 196 deletions(-)

-- 
Jens Axboe

