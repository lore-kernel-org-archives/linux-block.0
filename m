Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544620;
	b=TdFT8bot/9hJJtnwcGYwy7h/wQHvb0XP/RzALGvFKnEUVdTPvUZnfQOTQsJsgev7/9zQ
	 rKCBiAtOJWry3HrbAW+dBTEvqJGMMqwsbfS4qZ7p/30XXMsN/meqdnAjF/4MRAXEwMYFO
	 5oIE3YE3pnzgozkuSmygbI0w3RrwYfRxnWWZ7G19/y2SlnDD6b9GOcT/4NJQsPldqc1Pd
	 fKPZtVAodEZcuyOceu2ecOox7opFiRVsAXWTV2hmwC2Xsqur++WrJzMnICkZYSkO7FR++
	 8xtsq3imHvOQ0oSAg5OG0t6Bc4S5zwxyXNeMfsYUE2ShpUUO41wwXeAgEzTAskH7LYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=;
	b=grQ+xsvSCEQB5V57OysfdvH+13oBANoH5/nSiObnZ4163TucfImBIab6ACZonYaPrFu2
	 m1vnj2csKld/rbmf2XMqq7ME2qiZB+ZduTS74UciGpcTq66xC4R9u28y9S09ajSZ6LqMw
	 EKIUqDRh6fINQ5y2KhmLS41QpxYsnsXTCKBuW1ADL7CqRjmWLE3xuf37ofCgZEeDBW5Lo
	 7/chX88oiUoWnkd+E8f3fCnSTPc7btxH2nJ/esZ/ACClQ9P0xMDceMCemgPmeZRg5jOX+
	 vxZhGS2u+3GN7H+Yen5LhBENaWUcqK2x0mGd9Ap3u3xhDLVOSlup7XSwt1kLswH5QQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpwCDNdW;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8BE606A68B
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 11:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8BE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpwCDNdW
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6562141b3a.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 03:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544620; x=1799149420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=;
        b=tpwCDNdWN013LP7guk7WsLXViEiTIgNl1hzNDznkdw8Qb66lumlOMGgLEsxuATm6n+
         BWgMKaXpDyENPhYyImJ1AYnH1RrNlwJy5/Ttce308mcrBkBD4GKVmdmH2SGmQt0WXOlQ
         NpBj3Tsya0Mk9ypUfFLeIrXjalQ7I3pXNJnlWZ/Xm34j2Y0ky3bcaZEPdvMmTSrRh5d1
         +I38lZ5mdX16FwO3pFjLXmoJdkbwpiDCv10Snb2JkNESPA+DADG7yPJKJEDf4OiMaxZd
         vHzQew/+OmI03QLDXd7hS5IdsDRupkfO1xMIn001rh0VNm61LQef+0Ycm/AFh0cg+RkW
         2oqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544620; x=1799149420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=;
        b=OQ5XcAPhhFF1LLYhaPa1pgf29w3YbXygCoAHiIXjwinizHMo60JLM1J6WCkb98YEKl
         35pIpAHEBxm5KpOCRAstgaQ5J+HEi9oTs/wHCUxDWb+tPJKBGGONBeOEczDdx2heA+3v
         QQ4JuVir/q/jMXX/AoSUCBID+/RM0F74Xhk4hZjWxgi0sbUwVNKF/HjHcPYf5H53t+Bo
         qFm0FPRZJ1k7jKA46Ba/78047tHYNku9ZpbjqmYqzfkbcm7or+CWCeG0Wwn/7IfkGYtT
         q+T5Qsc4aw6q9fBkSG+zvGPKwG413Pie10D6v9trmNuCe1JEaDxufE1oz6VenfudDbOW
         9uaw==
X-Gm-Message-State: AB4q+uELIAo45Fk2FVPkPW1XZ50zB6aMDcCDInUUwbdUouhYNQMKH4WL
	88Lub271vfuB7OlKGNodcCi9tc6a4hZpygpOJ/+MZFfTNbuE45pcICdi
X-Gm-Gg: AZFdTZfyFXAEMqa6xwYCrYRYS8bTB1JmGI3atVZ/81zlUpkqysbczZP4dkLO0fUWYPN
	ab5S48rjrz2bkkx8Rn7ZMl/27Aae9j8sHlYiV5ZyYZN+kFavLgjyV8cr5BeDB5WybP5ef2GLfAN
	tQ4jGj7hLGcjpHztVsHw8AJfKUBjkyFM0xBDS245QqTfiWXqC0eIn09XnJOz68a430LeP1SioKb
	CvUO6vGrk7TJwLgaLRubpZPpkSdjSJ7gP6AANa4H7MEKRXSk3Z9Si9nQjedg+lLAOl/k2Sx5UpN
	Uf8kgAQ435EHmWeXJr7flBj5jIXKQgouDTyu97e8OX0v6Ki1jLfJYUkaKhT4a6eVwaNG0Abb0KH
	KHNMeM67PBoXU6JeTZPGFb3cCpuheXczi3zIwkAwmgQgYy/kLbwBlDBGVemtl2l4ZCFHhzKknBu
	+VyklNAB2Y4wHZ9TLVEKUYpDYAmEh3LUswlXmroSHcHsV/8XGLeNRAi+zHoOJykLINvusoM9oeK
	rqVN5L+tWJfP+HZBqczR3MYXz5vQH8TwZjQ/FWeHQwLnOdk/zJp47AXYJI+Q7aeQdrTSfnUAaG0
	m8t5nasVjKuiNTAzztkSKLarlho5Ay/svxPvqiotUXFIzw5XN91vu3VZWeR8vjLnhVXzMSp3CGU
	=
X-Received: by 2002:a05:6a00:b8e:b0:8f2:2cb8:2f90 with SMTP id d2e1a72fcca58-8f274e224bfmr19008953b3a.45.1798544619648;
        Tue, 29 Dec 2026 03:43:39 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm22386063b3a.16.2026.12.29.03.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:39 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] nvme: emit capacity and read-only uevents after unfreezing queue
Date: Tue, 29 Dec 2026 19:43:29 +0800
Message-ID: <20261229114331.694765-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

nvme_update_ns_info_generic(), nvme_update_ns_info_block(), and
nvme_update_ns_info() (for multipath head disks) call
set_capacity_and_notify() and/or set_disk_ro() while the request queue
is frozen under blk_mq_freeze_queue().  Both helpers emit uevents via
kobject_uevent_env() -> uevent_sock_mutex, creating a circular locking
dependency with fs_reclaim -> &q->q_usage_counter(io).

Patch 1 splits the resize logging and uevent notification out of
set_capacity_and_notify() into disk_notify_capacity_change().  Patch 2
keeps set_capacity() inside the frozen section and moves
disk_notify_capacity_change() and set_disk_ro() after
blk_mq_unfreeze_queue() at all three NVMe sites.  (An earlier attempt to
break the other end of the cycle in kobject_uevent_net_broadcast() was
rejected because avoiding blocking allocations under uevent_sock_mutex
is undesirable in the driver core.)

Zong Cao (2):
  block: split capacity change notification from
    set_capacity_and_notify()
  nvme: emit capacity and read-only uevents after unfreezing queue

 block/genhd.c            | 35 ++++++++++++++++++++++++++---------
 drivers/nvme/host/core.c | 35 ++++++++++++++++++++++++-----------
 include/linux/blkdev.h   |  2 ++
 3 files changed, 52 insertions(+), 18 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0

