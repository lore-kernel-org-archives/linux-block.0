Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311472;
	b=c/kkL63hGoP36+tCgMTD+Lz9lmry4iO1m1GCRFszb96UotIgjuV/P7R+1wbR0A91yWJ1
	 ztZCNQyhoxxzqJfwKWqCNX9gejBBgcqbEtT7yIpCJbfZEtnLDrQ0vAwGn4gj2/1s6e94j
	 4uJegD2S3EqdZnVvdwMPT8MDaskBaJjQ42E0fKcTPde7UXd7mxLykWm55RpzRRD4aYQUl
	 Ag7SD5juAdmjsuHipgHlPyshsPomfaGf2IdMwoAbeuV5GKoAlYWSoIJfqchOgyU/hsTOF
	 GXp2WIWRkpFjICqL8C3D7KJJlSzogS4u0hRZBrIypbGS64SZsBCaDVHlR6nyXTU27AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=hf8k7bCtqU+LU/HgEAMYbUrQiNHeKjJGBKna1LONccQ=;
	b=UfOlHrxDcNedvI8gj2tJug/hQS/myyjGq6tO0QSn3GaoXiOHp13Y8oUSGvfsG5T0lDx3
	 02Hkp5ZoRxPSu4uEgpbcNJL9h6BvzZsW9ejyKvCbVuyAV6ROyox+UytCAd175dmHnaqPu
	 sZ+4EFiM3O1P6dYC/H5RO0Oru6kcaVALIyzmKQdpAZUrlSc2ZOAzevQIxCQmPfJHssqj2
	 AiIaH0OkHengiZ01KrhP/ixYuFyDH+4/8+T0WOkZoQ1Nz7hIcofTB4CCKdGkdSZ24ZMEh
	 h7EQMUEVskXD0u28v03YByj4i06Vc65OS2/P9xJYNRgcrutMy8VGSgTTvLGhy8YIUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qlgU3M9B;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F2B606A31F
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 18:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qlgU3M9B
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so5574795eec.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 10:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798311470; x=1798916270; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hf8k7bCtqU+LU/HgEAMYbUrQiNHeKjJGBKna1LONccQ=;
        b=qlgU3M9BYrj85IOcJ8D3jFRFmLZU9zt9LaI9xjOvzVvMVM7MNDgNEVWIkARVovevjn
         SEBxn9ExGFE3OSt+pGR2lMAYwWjFcg3X8aJaV6dO22hb0kfzEc/f87ItromTQu1KXhFa
         A3Mr3mjuxyYri4zr+H2naAaqdBqDLW6hxE+jYQ/EYS8ZbYyJOCMF6Buku3Pzf6nB45UQ
         nJkci3IPQx68w6OJDzZthm+OMYgbq3s1vwia4GxZoTzwehKGmnL3wrzt5VcqRyuq6Qv0
         63LFtyA21CW0xywjt1Ks90EUWSqYHi26Bi/4rxQdazAlCmDy4dwHoV4iPYHclbRlyUVo
         n6jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311470; x=1798916270;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hf8k7bCtqU+LU/HgEAMYbUrQiNHeKjJGBKna1LONccQ=;
        b=KTO88XPdgyghtkyvGO5BIJob5dZpep2bZI6+Ylxc2H1VixO9P32gubqpLfvzE1KW1X
         GmQHsyRyYas44WdChNo5id9yT1OUZpZwevIBuhiw1pfK0HLQSqtKpig7KAgOBlhGWN17
         NMT/ID00W7uc1trvR0okZzFdRMfxa3En1gJCLvbRm9nitsKjISzyMnDHkFfwqh0ct6SW
         Ld18rGx3CYVOo7F4heZ9KlD69ZevoOcUzYMUWfXlaxbLz7z0E1Begvn/5gst5ANg8LJp
         zTfbU9QkIOkJHEcjJOR8JVzeraO4XExry2f41NSXSwvvNXQlWMEbUTTy4MUblYirBHS2
         nqgA==
X-Forwarded-Encrypted: i=1; AL+hErF8+2ke+YXNi91cdCGVtSamwGbmQs+qI4CuOkuZlPtBJGbJrZib6cySEl2h2n3WI9S949ZoZF15U/nB3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnTmZQPIRQYvuCbUqo9h+7hSrKEgyoq7hf5jFADIembSlS37w5
	Fe8b75zcIgFmUobQs1W8Jv65KpL17wKVmFgmbhAbhlqm/aBKF4W6vy7g024bFHgjzpo=
X-Gm-Gg: AZFdTZfh00Oj7M3kgCMm2mg260c6zLG+skcc5r9PJmdV/JkeJNt5TtNW0TbIPUi0CIs
	XcCSTzqPlQ040VVWAohmALb3ZNK86Uy9i11NZ+UvMWDFz568vsHQIAQb7sS3HE72RgPyDM++K3g
	K9ua7PjL6efSvqS55zPcrOsIrcvIfMQumr0IbloINLLQ7/KrApCp/dJf9197hn97fWGiENrh+da
	h3LfZ8pqvQVupoFe7sVAnRc6HUbQmLQIkwRFoLoZO6e0njTAFOiO4qhhlRwJE5KXr2qtx2OGcja
	2lixxVW/Gk34zSCxvBD+WqDvcaM1FpK/QZCghPeZCLUVlgsEJLqvrwzwnvb2LAq31RtfgLMIJcr
	VhqFJsqoYHpfT6SnnWtw/wcx/2d3P4nv8Sxy76/1iPA+i9knDQ8ZZ5tR3YYEYGabz1YMvTgRWgX
	m5Eb2tDPs5CPcHTTxXH0c+ynYxyyPgCeLejQh7IN+LcpP+JbC2o2RPoWyzFYJUvGn0dUUKL0A02
	cc3Q1ThM/Zcs3s/gS4Y/KxgdnYTKw4EdJ7V28rNJ/xJUTUtmLf24izJXX4wdG1CS/n75VWhbDdV
	PxEh92hhgr0vwQwUvQte297Bc0L/xq+z061G1b0XhBxaLC8k4qNTMkXXMc9XnMrs8U/ykQ6F4hE
	rPMyQl3v3D8TK03OMQccBFYfP/pDUiwK8HwsMc5ForuSHiL5uhFRvfc2eMGWzXgVOzDzUO2iDds
	2Me5OrKo1JN9PzoOB7Zw==
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr15220372eec.12.1798311470062;
        Sat, 26 Dec 2026 10:57:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm88277724eec.24.2026.12.26.10.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 10:57:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------JOTe0f7coTzsc0vQ0GiMA11E"
Message-ID: <878e9ff8-3bfa-47c2-b35f-3a765580b06f@kernel.dk>
Date: Sat, 26 Dec 2026 11:57:48 -0700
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
Subject: Re: [PATCH v6] blk-mq: dispatch kworker to housekeeping CPU when hctx
 cpumask is empty
To: atomlin@atomlin.com
Cc: tom.leiming@gmail.com, hare@suse.de, dwagner@suse.de, emilne@redhat.com,
 frederic@kernel.org, marco.crivellari@suse.com, tj@kernel.org, sean@ashe.io,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261226172701.1185552-1-atomlin@atomlin.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261226172701.1185552-1-atomlin@atomlin.com>

This is a multi-part message in MIME format.
--------------JOTe0f7coTzsc0vQ0GiMA11E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied to axboe/block-7.5 (09c6a57ac580). Build is clean, with and
without CONFIG_CPU_ISOLATION. The code is correct and does what it
says in a VM; the open points are in the commit message, and one
unanswered comment from Ming on v3. Has issues, minor; no respin of
the code needed.

Tested in a VM (8 CPUs, isolcpus=domain,4-7, PROVE_LOCKING, null_blk
with mq-deadline and queue depth 2), tracing where blk_mq_run_work_fn
is queued and run. Script and output are attached:
attach/isol-test.sh, attach/test-base.txt, attach/test-patched.txt.

  reads from isolated CPU 6        base            patched
  8 queues (empty hctx cpumask)    all on CPU 6    CPUs 0-3
  1 queue                          all on CPU 6    CPUs 0-3
  reads from housekeeping CPU 1    CPU 1           CPU 1

No lockdep or RCU splats on either kernel.

Ming's v3 comment ("the current code follows behavior of
schedule_work() and other related wq APIs, if you think it is wrong,
care to fix schedule_work() too") got no reply on the list and isn't
in the v4..v6 change logs. Frederic said on v4 that a workqueue flag
for this (WQ_PREFER_PERCPU) is in the works and called this patch a
hack that is needed until then. Do you want Ming's ack before
taking it?

The Fixes: tag only fits the empty hctx cpumask half. For
nr_hw_queues == 1 the local run predates a46c27026da1, so with
Cc: stable this changes where single queue devices run their queue
for IO from isolated CPUs in every stable tree back to 6.10. Is
that fine with you for stable, or should it go without the stable
tag?

Placement: I agree with block-7.5. It is a starvation of dispatch
on isolated CPUs with a SCHED_FIFO hog, there since v6.10, medium,
and the 7.5 merge window is open.

[PATCH v6] blk-mq: dispatch kworker to housekeeping CPU when hctx
cpumask is empty

> Commit a46c27026da1 ("blk-mq: don't schedule block kworker on isolated
> CPUs") excluded isolated CPUs from hctx->cpumask to prevent worker
> threads from executing block work on isolated CPUs. When all CPUs mapped
> to a hardware queue are isolated (i.e. blk_mq_hctx_empty_cpumask(hctx)
> evaluates to true), blk_mq_hctx_next_cpu() returns WORK_CPU_UNBOUND with
> the intention of offloading execution.

[ ... ]

> Fixes: a46c27026da1 ("blk-mq: don't schedule block kworker on isolated CPUs")

Ming replied to v3 that the current code follows what schedule_work()
and the other workqueue APIs do for work queued from an isolated CPU,
and asked for that to be handled there if it is considered wrong:

https://lore.kernel.org/all/20261016052203.489760-1-atomlin@atomlin.com/

I don't see an answer to that in the thread, and the v4..v6 change
logs don't take it up. The commit message still describes the local
run as an unintended result of a46c27026da1, which is not how the
author of that commit reads it. Can you answer that, and say in the
commit message why blk-mq should differ from the rest here?

It matters for the Fixes: and stable tags as well. The
nr_hw_queues == 1 case returned WORK_CPU_UNBOUND long before
a46c27026da1, so for single queue devices this is a change in
behaviour for IO submitted from an isolated CPU rather than a fix
for that commit.

> dispatch, while also introducing unwanted latency jitter on
> domain-isolated CPUs (e.g. via isolcpus=domain or an isolated cpuset
> partition, including when combined with nohz_full), defeating that
> commit's original objective.

The isolated cpuset partition case is only covered for queues that
were mapped after the partition was made. hctx->cpumask has the
isolated CPUs removed in blk_mq_map_swqueue() only, and nothing
remaps the queues when the HK_TYPE_DOMAIN mask changes. For a queue
that was mapped before, blk_mq_hctx_empty_cpumask() is false, so
blk_mq_hctx_next_cpu() never gets to the new helper and returns the
isolated CPU from hctx->cpumask.

I tried this in a VM with 8 CPUs, isolcpus=domain,4-7, and null_blk
with 8 queues, mq-deadline and a queue depth of 2. With this patch
applied, an isolated partition with CPUs 2-3 is made after the
device is set up, and then direct reads are run from CPU 2:

  workqueue_queue_work for blk_mq_run_work_fn:
     18144  req_cpu=2 cpu=2

A null_blk device created after the partition has the work go to
CPUs 0-1 as expected. That gap comes from a46c27026da1 and not from
this patch, but the commit message should not claim the case, or
the patch should handle it.

> +static inline int blk_mq_hctx_unbound_cpu(void)
> +{
> +#ifdef CONFIG_CPU_ISOLATION
> +	if (static_branch_unlikely(&housekeeping_overridden)) {
> +		int cpu;
> +
> +		guard(preempt)();
> +		if (!cpu_is_isolated(smp_processor_id()))
> +			return WORK_CPU_UNBOUND;
> +
> +		cpu = cpumask_any_and_distribute(housekeeping_cpumask(HK_TYPE_DOMAIN),
> +						 cpu_online_mask);
> +		if (cpu < nr_cpu_ids)
> +			return cpu;
> +	}
> +#endif
> +	return WORK_CPU_UNBOUND;
> +}

The code does what it says for the boot time case. In the same VM,
reads from isolated CPU 6 had all ~18000 blk_mq_run_work_fn items
queued and run on CPU 6 before the patch, for both an 8 queue and a
single queue null_blk device. With the patch none were, and no
lockdep or RCU complaints showed up with PROVE_LOCKING. IO from a
housekeeping CPU is unchanged.

Two smaller things. This picks a new CPU on every call, where the
regular path stays on one CPU for BLK_MQ_CPU_WORK_BATCH runs, so
hctx->run_work moves between all housekeeping CPUs under load (it
was spread over CPUs 0-3 in the test above). And q->requeue_work is
still queued with WORK_CPU_UNBOUND by blk_mq_kick_requeue_list() and
blk_mq_delay_kick_requeue_list(), so a requeue from an isolated CPU
runs the kblockd worker there like before. I did not test that one.

-- 
Jens Axboe

--------------JOTe0f7coTzsc0vQ0GiMA11E
Content-Type: application/x-sh; name="isol-test.sh"
Content-Disposition: attachment; filename="isol-test.sh"
Content-Transfer-Encoding: 7bit

#!/bin/bash
# Run in a vng guest booted with 8 CPUs and isolcpus=domain,4-7.
# Shows where blk-mq queues hctx->run_work for IO from isolated CPUs.
OUT=${1:-/tmp}
T=/sys/kernel/tracing
mount -t tracefs none $T 2>/dev/null
mount -t configfs none /sys/kernel/config 2>/dev/null
cat /proc/cmdline
echo "isolated: $(cat /sys/devices/system/cpu/isolated)"

mknull() { # name queues
	local d=/sys/kernel/config/nullb/$1
	mkdir $d || exit 1
	echo $2 > $d/submit_queues
	echo 0 > $d/poll_queues
	echo 2 > $d/hw_queue_depth
	echo 2 > $d/irqmode
	echo 200000 > $d/completion_nsec
	echo 1024 > $d/size
	echo 0 > $d/memory_backed
	echo 1 > $d/power || exit 1
	echo mq-deadline > /sys/block/$1/queue/scheduler
}

runio() { # label dev cpu
	echo > $T/trace
	echo 1 > $T/events/workqueue/workqueue_queue_work/enable
	echo 1 > $T/events/workqueue/workqueue_execute_start/enable
	for i in 1 2 3 4; do
		taskset -c $3 dd if=/dev/$2 of=/dev/null bs=4k count=3000 iflag=direct 2>/dev/null &
	done
	wait
	echo 0 > $T/events/workqueue/workqueue_queue_work/enable
	echo 0 > $T/events/workqueue/workqueue_execute_start/enable
	echo "== $1: IO on $2 from CPU $3"
	echo "   run_work queued, by target cpu:"
	grep 'workqueue_queue_work.*blk_mq_run_work_fn' $T/trace |
		sed 's/.* req_cpu=\([0-9]*\) cpu=\([0-9]*\).*/     req_cpu=\1 cpu=\2/' | sort | uniq -c
	echo "   blk_mq_run_work_fn executed, by cpu:"
	grep 'workqueue_execute_start.*blk_mq_run_work_fn' $T/trace |
		sed 's/.*\[\([0-9]*\)\].*/     cpu=\1/' | sort | uniq -c
}

mknull nullb8 8
mknull nullb1 1
echo "nullb8 hctxs: $(ls /sys/block/nullb8/mq | wc -l), nullb1 hctxs: $(ls /sys/block/nullb1/mq | wc -l)"
runio "multi queue, empty hctx cpumask" nullb8 6
runio "single queue" nullb1 6
runio "multi queue, housekeeping CPU" nullb8 1
runio "single queue, housekeeping CPU" nullb1 1

# cpuset isolated partition made after nullb8 was mapped
mount -t cgroup2 none /sys/fs/cgroup 2>/dev/null
C=/sys/fs/cgroup
echo +cpuset > $C/cgroup.subtree_control
mkdir $C/iso
echo 2-3 > $C/iso/cpuset.cpus
echo isolated > $C/iso/cpuset.cpus.partition
echo "partition: $(cat $C/iso/cpuset.cpus.partition) isolated now: $(cat /sys/devices/system/cpu/isolated) $(cat $C/cpuset.cpus.isolated 2>/dev/null)"
mknull nullb8b 8
echo $$ > $C/iso/cgroup.procs
runio "cpuset partition 2-3, device mapped before" nullb8 2
runio "cpuset partition 2-3, device mapped after" nullb8b 2
runio "cpuset partition 2-3, single queue" nullb1 2
echo $$ > $C/cgroup.procs
dmesg | grep -iE "WARNING|BUG:|suspicious" | head -20
echo "== done"
--------------JOTe0f7coTzsc0vQ0GiMA11E
Content-Type: text/plain; charset=UTF-8; name="test-base.txt"
Content-Disposition: attachment; filename="test-base.txt"
Content-Transfer-Encoding: base64

aXNvbGF0ZWQ6IDQtNwpudWxsYjggaGN0eHM6IDgsIG51bGxiMSBoY3R4czogMQo9PSBtdWx0
aSBxdWV1ZSwgZW1wdHkgaGN0eCBjcHVtYXNrOiBJTyBvbiBudWxsYjggZnJvbSBDUFUgNgog
ICBydW5fd29yayBxdWV1ZWQsIGJ5IHRhcmdldCBjcHU6CiAgMTgxMjUgICAgICByZXFfY3B1
PTY0IGNwdT02CiAgIGJsa19tcV9ydW5fd29ya19mbiBleGVjdXRlZCwgYnkgY3B1OgogIDE3
ODI4ICAgICAgY3B1PTAwNgo9PSBzaW5nbGUgcXVldWU6IElPIG9uIG51bGxiMSBmcm9tIENQ
VSA2CiAgIHJ1bl93b3JrIHF1ZXVlZCwgYnkgdGFyZ2V0IGNwdToKICAxODE5MCAgICAgIHJl
cV9jcHU9NjQgY3B1PTYKICAgYmxrX21xX3J1bl93b3JrX2ZuIGV4ZWN1dGVkLCBieSBjcHU6
CiAgMTc3MzcgICAgICBjcHU9MDA2Cj09IG11bHRpIHF1ZXVlLCBob3VzZWtlZXBpbmcgQ1BV
OiBJTyBvbiBudWxsYjggZnJvbSBDUFUgMQogICBydW5fd29yayBxdWV1ZWQsIGJ5IHRhcmdl
dCBjcHU6CiAgMTgxNzggICAgICByZXFfY3B1PTEgY3B1PTEKICAgYmxrX21xX3J1bl93b3Jr
X2ZuIGV4ZWN1dGVkLCBieSBjcHU6CiAgMTc3MDQgICAgICBjcHU9MDAxCj09IHNpbmdsZSBx
dWV1ZSwgaG91c2VrZWVwaW5nIENQVTogSU8gb24gbnVsbGIxIGZyb20gQ1BVIDEKICAgcnVu
X3dvcmsgcXVldWVkLCBieSB0YXJnZXQgY3B1OgogIDE4MzAzICAgICAgcmVxX2NwdT02NCBj
cHU9MQogICBibGtfbXFfcnVuX3dvcmtfZm4gZXhlY3V0ZWQsIGJ5IGNwdToKICAxNzQ1MiAg
ICAgIGNwdT0wMDEKcGFydGl0aW9uOiBpc29sYXRlZCBpc29sYXRlZCBub3c6IDQtNyAyLTcK
PT0gY3B1c2V0IHBhcnRpdGlvbiAyLTMsIGRldmljZSBtYXBwZWQgYmVmb3JlOiBJTyBvbiBu
dWxsYjggZnJvbSBDUFUgMgogICBydW5fd29yayBxdWV1ZWQsIGJ5IHRhcmdldCBjcHU6CiAg
MTgwNzkgICAgICByZXFfY3B1PTIgY3B1PTIKICAgYmxrX21xX3J1bl93b3JrX2ZuIGV4ZWN1
dGVkLCBieSBjcHU6CiAgMTc4NDggICAgICBjcHU9MDAyCj09IGNwdXNldCBwYXJ0aXRpb24g
Mi0zLCBkZXZpY2UgbWFwcGVkIGFmdGVyOiBJTyBvbiBudWxsYjhiIGZyb20gQ1BVIDIKICAg
cnVuX3dvcmsgcXVldWVkLCBieSB0YXJnZXQgY3B1OgogIDE4MTI1ICAgICAgcmVxX2NwdT02
NCBjcHU9MgogICBibGtfbXFfcnVuX3dvcmtfZm4gZXhlY3V0ZWQsIGJ5IGNwdToKICAxNzg3
MSAgICAgIGNwdT0wMDIKPT0gY3B1c2V0IHBhcnRpdGlvbiAyLTMsIHNpbmdsZSBxdWV1ZTog
SU8gb24gbnVsbGIxIGZyb20gQ1BVIDIKICAgcnVuX3dvcmsgcXVldWVkLCBieSB0YXJnZXQg
Y3B1OgogIDE4MTA0ICAgICAgcmVxX2NwdT02NCBjcHU9MgogICBibGtfbXFfcnVuX3dvcmtf
Zm4gZXhlY3V0ZWQsIGJ5IGNwdToKICAxNzkyMSAgICAgIGNwdT0wMDIKPT0gZG9uZQoK
--------------JOTe0f7coTzsc0vQ0GiMA11E
Content-Type: text/plain; charset=UTF-8; name="test-patched.txt"
Content-Disposition: attachment; filename="test-patched.txt"
Content-Transfer-Encoding: base64

aXNvbGF0ZWQ6IDQtNwpudWxsYjggaGN0eHM6IDgsIG51bGxiMSBoY3R4czogMQo9PSBtdWx0
aSBxdWV1ZSwgZW1wdHkgaGN0eCBjcHVtYXNrOiBJTyBvbiBudWxsYjggZnJvbSBDUFUgNgog
ICBydW5fd29yayBxdWV1ZWQsIGJ5IHRhcmdldCBjcHU6CiAgIDIwNzAgICAgICByZXFfY3B1
PTAgY3B1PTAKICAgIDQ2NyAgICAgIHJlcV9jcHU9MCBjcHU9MQogICAgIDQyICAgICAgcmVx
X2NwdT0wIGNwdT0yCiAgICAyNjEgICAgICByZXFfY3B1PTAgY3B1PTMKICAgIDIwMSAgICAg
IHJlcV9jcHU9MSBjcHU9MAogICAyMzU2ICAgICAgcmVxX2NwdT0xIGNwdT0xCiAgICAxNjIg
ICAgICByZXFfY3B1PTEgY3B1PTIKICAgIDEyMSAgICAgIHJlcV9jcHU9MSBjcHU9MwogICAx
MjQzICAgICAgcmVxX2NwdT0yIGNwdT0wCiAgICA0MTQgICAgICByZXFfY3B1PTIgY3B1PTEK
ICAgIDk0OSAgICAgIHJlcV9jcHU9MiBjcHU9MgogICAgMjMzICAgICAgcmVxX2NwdT0yIGNw
dT0zCiAgICAyMzEgICAgICByZXFfY3B1PTMgY3B1PTAKICAgIDUxOSAgICAgIHJlcV9jcHU9
MyBjcHU9MQogICAgNDM1ICAgICAgcmVxX2NwdT0zIGNwdT0yCiAgIDE2NTQgICAgICByZXFf
Y3B1PTMgY3B1PTMKICAgNDYzOSAgICAgIHJlcV9jcHU9NjQgY3B1PTAKICAgMjQ0OCAgICAg
IHJlcV9jcHU9NjQgY3B1PTEKICAgIDQ4NiAgICAgIHJlcV9jcHU9NjQgY3B1PTIKICAgIDg3
MyAgICAgIHJlcV9jcHU9NjQgY3B1PTMKICAgYmxrX21xX3J1bl93b3JrX2ZuIGV4ZWN1dGVk
LCBieSBjcHU6CiAgIDgzNDQgICAgICBjcHU9MDAwCiAgIDYxMjEgICAgICBjcHU9MDAxCiAg
IDIwMjYgICAgICBjcHU9MDAyCiAgIDMwNzkgICAgICBjcHU9MDAzCj09IHNpbmdsZSBxdWV1
ZTogSU8gb24gbnVsbGIxIGZyb20gQ1BVIDYKICAgcnVuX3dvcmsgcXVldWVkLCBieSB0YXJn
ZXQgY3B1OgogICAxMTE1ICAgICAgcmVxX2NwdT0wIGNwdT0wCiAgICAgMzggICAgICByZXFf
Y3B1PTAgY3B1PTEKICAgMTc5MiAgICAgIHJlcV9jcHU9MCBjcHU9MgogICAgIDI0ICAgICAg
cmVxX2NwdT0wIGNwdT0zCiAgICAgIDYgICAgICByZXFfY3B1PTEgY3B1PTAKICAgMTI0OCAg
ICAgIHJlcV9jcHU9MSBjcHU9MQogICAgIDMxICAgICAgcmVxX2NwdT0xIGNwdT0yCiAgIDE2
ODMgICAgICByZXFfY3B1PTEgY3B1PTMKICAgIDkyMyAgICAgIHJlcV9jcHU9MiBjcHU9MAog
ICAgIDQ3ICAgICAgcmVxX2NwdT0yIGNwdT0xCiAgIDE5NzYgICAgICByZXFfY3B1PTIgY3B1
PTIKICAgICAyMyAgICAgIHJlcV9jcHU9MiBjcHU9MwogICAgICA5ICAgICAgcmVxX2NwdT0z
IGNwdT0wCiAgIDExMDUgICAgICByZXFfY3B1PTMgY3B1PTEKICAgICAzOCAgICAgIHJlcV9j
cHU9MyBjcHU9MgogICAxODE3ICAgICAgcmVxX2NwdT0zIGNwdT0zCiAgIDE4OTkgICAgICBy
ZXFfY3B1PTY0IGNwdT0wCiAgIDI0NzMgICAgICByZXFfY3B1PTY0IGNwdT0xCiAgIDM3NjIg
ICAgICByZXFfY3B1PTY0IGNwdT0yCiAgIDM2MDkgICAgICByZXFfY3B1PTY0IGNwdT0zCiAg
IGJsa19tcV9ydW5fd29ya19mbiBleGVjdXRlZCwgYnkgY3B1OgogICAzOTQ1ICAgICAgY3B1
PTAwMAogICA0ODk0ICAgICAgY3B1PTAwMQogICA3NTg2ICAgICAgY3B1PTAwMgogICA3MTQ4
ICAgICAgY3B1PTAwMwo9PSBtdWx0aSBxdWV1ZSwgaG91c2VrZWVwaW5nIENQVTogSU8gb24g
bnVsbGI4IGZyb20gQ1BVIDEKICAgcnVuX3dvcmsgcXVldWVkLCBieSB0YXJnZXQgY3B1Ogog
IDE4Mjg3ICAgICAgcmVxX2NwdT0xIGNwdT0xCiAgIGJsa19tcV9ydW5fd29ya19mbiBleGVj
dXRlZCwgYnkgY3B1OgogIDE3Mzk1ICAgICAgY3B1PTAwMQo9PSBzaW5nbGUgcXVldWUsIGhv
dXNla2VlcGluZyBDUFU6IElPIG9uIG51bGxiMSBmcm9tIENQVSAxCiAgIHJ1bl93b3JrIHF1
ZXVlZCwgYnkgdGFyZ2V0IGNwdToKICAxODExMCAgICAgIHJlcV9jcHU9NjQgY3B1PTEKICAg
YmxrX21xX3J1bl93b3JrX2ZuIGV4ZWN1dGVkLCBieSBjcHU6CiAgMTc4MDQgICAgICBjcHU9
MDAxCnBhcnRpdGlvbjogaXNvbGF0ZWQgaXNvbGF0ZWQgbm93OiA0LTcgMi03Cj09IGNwdXNl
dCBwYXJ0aXRpb24gMi0zLCBkZXZpY2UgbWFwcGVkIGJlZm9yZTogSU8gb24gbnVsbGI4IGZy
b20gQ1BVIDIKICAgcnVuX3dvcmsgcXVldWVkLCBieSB0YXJnZXQgY3B1OgogIDE4MTQ0ICAg
ICAgcmVxX2NwdT0yIGNwdT0yCiAgIGJsa19tcV9ydW5fd29ya19mbiBleGVjdXRlZCwgYnkg
Y3B1OgogIDE3NzUwICAgICAgY3B1PTAwMgo9PSBjcHVzZXQgcGFydGl0aW9uIDItMywgZGV2
aWNlIG1hcHBlZCBhZnRlcjogSU8gb24gbnVsbGI4YiBmcm9tIENQVSAyCiAgIHJ1bl93b3Jr
IHF1ZXVlZCwgYnkgdGFyZ2V0IGNwdToKICAgNDY0NCAgICAgIHJlcV9jcHU9MCBjcHU9MAog
ICAxMjg5ICAgICAgcmVxX2NwdT0wIGNwdT0xCiAgICAyODQgICAgICByZXFfY3B1PTEgY3B1
PTAKICAgNTY0OSAgICAgIHJlcV9jcHU9MSBjcHU9MQogICAzNTc2ICAgICAgcmVxX2NwdT02
NCBjcHU9MAogICAzMTk1ICAgICAgcmVxX2NwdT02NCBjcHU9MQogICBibGtfbXFfcnVuX3dv
cmtfZm4gZXhlY3V0ZWQsIGJ5IGNwdToKICAgODQ2NCAgICAgIGNwdT0wMDAKICAxMDA3NCAg
ICAgIGNwdT0wMDEKPT0gY3B1c2V0IHBhcnRpdGlvbiAyLTMsIHNpbmdsZSBxdWV1ZTogSU8g
b24gbnVsbGIxIGZyb20gQ1BVIDIKICAgcnVuX3dvcmsgcXVldWVkLCBieSB0YXJnZXQgY3B1
OgogICA1MTk1ICAgICAgcmVxX2NwdT0wIGNwdT0wCiAgICA0OTAgICAgICByZXFfY3B1PTAg
Y3B1PTEKICAgMTAxOCAgICAgIHJlcV9jcHU9MSBjcHU9MAogICA0NjY2ICAgICAgcmVxX2Nw
dT0xIGNwdT0xCiAgIDI1MTUgICAgICByZXFfY3B1PTY0IGNwdT0wCiAgIDQ4NzcgICAgICBy
ZXFfY3B1PTY0IGNwdT0xCiAgIGJsa19tcV9ydW5fd29ya19mbiBleGVjdXRlZCwgYnkgY3B1
OgogICA4NTc1ICAgICAgY3B1PTAwMAogICA5OTUxICAgICAgY3B1PTAwMQo9PSBkb25lCgo=


--------------JOTe0f7coTzsc0vQ0GiMA11E--
