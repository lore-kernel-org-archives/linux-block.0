Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377633;
	b=lCQxZvqKWcjUo1Z7YkFbJ2POBH6qSpCxeAiL3pRNHiTUOJrhms2c01Pd/suItqcRy7+j
	 gIr4snTMZPol5hgVaTI8+3OiIez85tjM533tboKXZ28ywLPK5XUoZs8/sRqj8WIQyqnU0
	 3M7vGPsTUUmyb887IzBUJtcHbPOyNRCbotN9zYfm8AWqWSnIkX3aX/jburjXd9X4kK8qV
	 hmXfeb1Uktj7l9vpIorKjYKlv/SgakkCFc4FY1xNU7zbeERkkm0lRxqC9JZe9XMS7dqwA
	 MR2PNemuPvJmYnvhd4+bxgZ94agpj2btGXayXhUExkvURmQMkz0p6KiYwPQZh/VDByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0pDy0Y5+vu9w74axT01uIE0XnW3IjL0QCgLziaTN4zc=;
	b=Q80wtRNiy961aYlTyIa4uvA9FcPIqe39cMOOvOEL848fzsfjo3TGv1HQbf+PINRrL8eg
	 DLqMiBGTV9iFCGAI49Pzy9eyXUKA9yw2l1eQhxL25Q2eclMoexRd+ahtRUboR99xWJsXr
	 k4SXWGssVmK7leSWTG4VU0icRn3DmF/s3KlbK5XjUCDS3hOUy3k8nMzI6kkv1zqB5Meym
	 RKRAkmcgtm0bs7ldOKy74JNRQYwFFRDpu/Z3xrMG2lhB55c3+Xlf1shlaaaHR0aDMGU/Q
	 VjXtge6q2jdq2iJ6hat/vz3AjJyLxBSnVjozvtdVvzYZnNDr6GKSpPtdANvR/6ZGYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqB6Az2I;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721D2606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 13:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqB6Az2I
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso9043756c88.0
        for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 05:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377633; x=1798982433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0pDy0Y5+vu9w74axT01uIE0XnW3IjL0QCgLziaTN4zc=;
        b=JqB6Az2IGvBXWmKyJOXOwoAgAHKTMCEc7BincGH6/bMMMb7vRUNvy3lQyqfbQvGKBH
         QRzxgiblFyXq6XH4oeZtX/mGOfY5hIrqBES6RIqGCCQwPKnmn3yBVFcHblPOTysRYlBy
         gPGUyPS+lPTF11Y3XUJlxC8sO7KO0JXf1pmOvYHcXJsNLCstYtaZDub1MvBvV/zWRT8U
         p3xvBpGZD14q40hA4CP7eGfxAByKMRWhTPC5vx3OEHKVYUbvYgc3UaCIWI3Y6dSZVAm7
         SNV0UfdbQEBnujYxV1KE0eTakZcEt1BviNnqFDtI5JdIFRaCyX+gTO/ctHTKrQvEmDex
         74zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377633; x=1798982433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pDy0Y5+vu9w74axT01uIE0XnW3IjL0QCgLziaTN4zc=;
        b=W6L9bVQq/ft41PUaZ99VKCZBjkSPJi3sHYtdaMWFdWWYkMOyxH12KkQxY+/8R+OFAT
         ssffYRBtSyeHKlDb4zB478ECo4Yr4Na1P167NTL9fcoPxQ35w79bC9SeR2hfhHGiIQRG
         wXlejj1jCp4n6hvWh9yaZEKgrQBiByJ5jIc83jJr1g4YVw/PSDGC7fPqYISjk2qXkSy7
         Mw1seHhqMXq6v21um9FWTqETWdhcsd6CJry+1wdoBo3TEOm3uE7pgVFGc8RZ3zyf9FXX
         0UAxE/VpcKYFZdmh/b6igmZsiCZPcBCoaUgKvZbEnlg0adG/QSqcarJCosq4opzj+9V+
         BZDw==
X-Forwarded-Encrypted: i=1; AL+hErFCKyxZw/s6hmIW440dpoYRRJ+ryEhHbAKxr/HUknVk0cpiJGsfCsgIkNR7jU6KgU1f7c5PVqhHJ+eVcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHszN4BDX1ygp8lteQGR6bEzm0QJH+DaIyFdfCJf9RucoIOYBeg
	dpbFQQY+/Ntn2Bhnfqxv6QycrFq8btI5+oo2KTLlj+7jvJfIUG3MHWWA
X-Gm-Gg: AZFdTZcXWiiB9N23bDaqcjRJ7hU16eHPMNonApDJvkWuLmLDkvV/PSz7seaJaFvg9xL
	ziTP/fNq3MnBnEfkUTvAzqBB5ujPIZqcY8bSqtuObyIWTWqZKjLT/EORTQMBvi4Tx3uCV1tAdps
	mlaHPyHg/9LRSK9eS7MyTxqn8MxF6lbZHy+2R9M4SK9HWRnDZ82/+YY83olYx2OGhwGlqDpaTIE
	BEHJFE4ufVOXhSWF/rjkINAx903KhjY57JiNgnP9Vfv0788nQfCTqTJjqZ1MH/gm/dya17Wyc5T
	PSMAkRlKrFa+OnXm2BmRiTSszjPO10s9/sPEBNNDEUMQsPqSN7rZYdcKXBWoRvDHMGj1h8A81rP
	dJUGX6G6sZpKgzT5B0t5Q4cUQTac5m9iALJMqEGgvOgQCZlZW14WtXqSXFs0UtNb9+PMPt9/mBO
	7Jh29nopo4LvCzkCTBbdOR3kG5UP9kILi4Uht6Sc+ayWiuyouKEpzGVk8TZznBTHM05PfNMK+pa
	qPIloYNAywqpeF1dg3cvaFQjzgxVyOQaQIzn5xV4r+6I66f86bqiB7XCgi0H733fFPM5zU4mNyF
	nvbvzMXeEHLB8jwR6T8ukgnuz8bC3WeJTGvwnyOKxoe1CmH3T4QrsDHs65OMKvISqfHXKF9FWdS
	JyrLz2FUHZwob
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr16918479c88.16.1798377632413;
        Sun, 27 Dec 2026 05:20:32 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm79777887c88.10.2026.12.27.05.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:20:31 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: bvanassche@acm.org,
	josef@bacik.io
Cc: axboe@kernel.dk,
	linux-block@vger.kernel.org,
	edumazet@kernel.org,
	syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com,
	syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com,
	syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
Subject: Re: [PATCH 0/8] nbd: Defer request transmission to a workqueue
Date: Sun, 27 Dec 2026 18:50:25 +0530
Message-ID: <20261227132025.1634717-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1797494506.0dfd8ce16162@bacik.io>
References: <cover.1794865298.git.bvanassche@acm.org> <1797494506.0dfd8ce16162@bacik.io>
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

Hi Bart, Josef,

This series fixes three syzbot reports in nbd. I applied it to mainline
a79543c10b20 and removed the nbd_reclassify_socket() call that
553d28925fde added.

1) 95c9d8eea222a3da64f8, "possible deadlock in cgroup_attach_task_all".
   My reproducer for it, over IPv4 and IPv6, splats 3/3 on mainline and
   0/3 with the series.

2) 9b95ff76ab8e05e53422, "locking bug in tcp_sendmsg", and

3) d89dddba22e48805d194, "WARNING in tcp_sendmsg", which has no
   reproducer on the dashboard.

For 2 and 3 I ran the C reproducer of 9b95 on the syzbot config. All
three mainline runs warned within five minutes: twice with the d89 warning
(!sock_owned_by_user_nocheck() in release_sock() from tcp_sendmsg()) and
once with the 9b95 one. Three ten-minute runs with the series did not
warn. Both warnings come from nbd_reclassify_socket(), which patch 6
removes.

I also ran a small stress test with KASAN and lockdep, using three
connections and 90 seconds per case, against a server in the same VM:
plain I/O, stalled replies with request timeouts, dropped connections,
NBD_CLEAR_SOCK and NBD_DISCONNECT under I/O, and netlink reconfigure
after killing a connection. No splats and no data mismatches.

I also measured performance, with the series as posted and with the three
changes Josef listed (WQ_PERCPU, a second list for writes, MSG_MORE).
That is my own version written from the description, not Josef's patch.
4-vCPU KVM guest on an i5-1135G7, no debug options, server in the guest
answering from memory, io_uring load, median of three runs.

                               mainline    series    + changes
  4k write QD1, kIOPS              25.3      17.3         24.6
  4k write QD32, kIOPS               66        49           99
  4k read QD32, kIOPS                59        60           67
  4 connections x QD32:
    4k write, kIOPS                 138       121          167
    4k read, kIOPS                  132       119          143
  1M write QD4, IOPS               2410      2201         2249
  1M read QD4, IOPS                2384      2369         2781

  4k read during buffered writes, mean / p99 in ms:
    loopback                  1.8 / 3.7  83 / 168    2.2 / 9.8
    veth + tbf, 1 Gbit/s        34 / 69 2765 / 2953    34 / 35
    veth + tbf, 10 Gbit/s      7.6 / 12 439 / 629     8.4 / 17

So the series needs those changes. With them IOPS are at or above mainline
except QD1 writes (3% lower) and 1M writes (7% lower), and read latency is
close apart from a higher p99 on the fast paths.

The 10 Gbit/s row is CPU bound here (the writer reaches about 4 Gbit/s),
so it says little about the gap you saw there, Josef. With the link as
the limit (2.5 Gbit/s), reads took 13.3 ms on mainline and 13.6 ms with
the changes. A flood of reads slows QD1 writes to about 300 IOPS on all
three, so the second list does not add write starvation that I can see.
The KASAN and lockdep stress runs above are also clean with the changes.

I also tried bounding the queued write bytes with BLK_STS_DEV_RESOURCE, to
leave writes in the I/O scheduler, instead of the second list. Reads were
far slower (about 1 s mean at 1 Gbit/s), so the second list is better.

Could the next version carry:

  Reported-by: syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
  Closes: https://syzkaller.appspot.com/bug?extid=95c9d8eea222a3da64f8
  Reported-by: syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com
  Closes: https://syzkaller.appspot.com/bug?extid=9b95ff76ab8e05e53422
  Reported-by: syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
  Closes: https://syzkaller.appspot.com/bug?extid=d89dddba22e48805d194

Tested-by: Wahid Khan <wahidzk0091@gmail.com>

Thanks,
Wahid
