Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849314;
	b=YVQc8wFLupOS9LuHYi7OPautHHviyyW4EjVA6hXkx47SYjX+q55rmkxTRwaXJJj2PaeP
	 YqvpkpW5i+0vIfe9blI1JYEBnqIMD1hjtDDuJ1VoCI+3HLWScpNIzHV8tBvNlZcVczaDZ
	 8WvwuJ/9fIJ1uJzyeeryI2Wnvem1Ky4uhPKKvouT10SlMICW2PLpQ216PyfeTIXF6BEq8
	 4/bx4/tj06at9u+g4hjsEgdecm5GPmjUBRBDOVui+yitaas0R59898MpX4NHlMg7emlrm
	 GQa3OEzNcIGnFLcc8cidVE/Vo3b7SugIBP8MTN3smg6kp57Xta5+GA9cvG3lHRNHgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gh3BEs+P4iSX4WqqZsg2waadnvexKk3vx4MK4MYW9D0=;
	b=xRSjQztmC8OKK9KtgutY+I6Dt5mvHlAAp1HJJRUxoisD2FIqQJ4S5BTNoQx/bxS9zWp9
	 Yl4iq/TmwczdA8Ukv5nbGXK0ZH/ycM3puBMGT7nLBJn2kVL18KSUPaTzurUf4RA29rwsF
	 m1+a9y/0ciFvm/WOmms/fEz7UA2CbQckpJhFhRrQgkNcpvDk/CB4frnCaB0fh5MXO927H
	 P6ycEPcXbTNuzKpq7Qlzxjhu5rA9WIkh9G7b7gJq7CgHB00ElmxyDY7GlH/78LdCdatte
	 Z3rTTDOTfjVXMIVHaF38CmpjpvQVg2HwnXqm06K/lkoY1o70coY8hRNFbEjKr9Rxzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L03JRknY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFA3606A32F
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 20:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L03JRknY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1149917f8f.3
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 12:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849312; x=1797454112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gh3BEs+P4iSX4WqqZsg2waadnvexKk3vx4MK4MYW9D0=;
        b=L03JRknYDave0UNacX/7KnHknBI75kTTSJceuAS4nbUiTrqjkOA1cD3U+2ZKPP5wRh
         3QqlJacsh4FZe7K6rjuqrmizdWda2+kLZPf/llKf9uLNrXPhswIE68nur2VQPSB25++E
         qpomBfq4tATVuSq+E5DMo4KPEau80lUJt2rBYZ3Lft7DetQBZySXmnrFXgKfWrCgyk84
         860+ZtZM1XH6THfTGB5VsLieDq8TPNv9REG1oa5NoaS5Lp19tiuJe4DswsSoxP83mkBM
         x5waSWC0c4o19o0q5TmjNitvDT3hA6VlNdOO5AQGGb93cZNy+Qz0eeM/SErv5fmbkyzp
         jRnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849312; x=1797454112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gh3BEs+P4iSX4WqqZsg2waadnvexKk3vx4MK4MYW9D0=;
        b=hnulSeZ/8RXS65Hpr3YvsIPFuDKBBjnz+qrT57n7eGOaB1BzM7e6b3ZULZrctYDMFo
         JQLVaM3X28+BsmwRAi4foYw/aY1Iemf+MQhqNSKI4TWv6mQib96WSw78z4TSWxfWvS4m
         K5cy7HUjdJ08AUMuqnUDHTc6eZjoGXSvBrL4/d47IdvXVXYwGnczWixEi+1/GK7MJv7z
         N51Ed0pfjpZEEcdw0bZI9J93KQd8EfEGtzu+de+7XoRh6GiEp9YDeD2vE9T2sM+I0ay4
         vEhEq9XbvHEDdrrSkCOOx071QJtpT2GmzGRgNFfWWkgORVwRJOAAmrqzP9HrT+dOditP
         teSA==
X-Forwarded-Encrypted: i=1; AL+hErFav7cTSrEp5rSfyrgR/k+MINQcNMrTN4gxxaU02gPXgnRNhPccC1BKgJOLzPAIJxsQq7GlMJgeZb9dpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z849LQEBWIW9VqKljrHVmnCl+vdJW/ciPlHjN2+bWysS0Nl6a/s
	JtEKCbro/KS6Usjvc8R3P1IM19qbdTLqOh0s6k/77lnC0NleIou3PXNX
X-Gm-Gg: AZFdTZdd1NjDb98pbgecXqAVutftVZkJFUanKBOVi60cqOo1meCNukzJyZtk0Z7wemy
	1Gf7YZ/mxrvWS1pTEyJPSVo4JDoEzyglg7oUvnruoZazCwkLyj5JPVqGROH3px47i+2ygdaDF4b
	az0ATiVU/VEoZ35VM/r59nUQP8AUb9P7P1U0PRP3PZtmJBAhTRuJqv45j0m50XriOnWIwlqjbjX
	8hsfuFBGydoWmqj+BKNzTXYWFT4NmfK3riaT3Ei1fupp2WD7ARGXr35ykCzOg92cMA4Q8e43/ke
	h1raNGB/FGqDKAikHXyjV+tUeXlq3bK3V0y+yt9EjEkntvqOi9PI36G9A0PO/TD1XlGVBFXQZTj
	ERGxV2biDV7LxlYRf3FM8akO+JZbypZ4QyPmDDqA/pe2NWE2UxGwgDzUgzKmKaQsH3cAjgPPp2E
	yecFbACtbP0e5JBfBhaXMM6a5IPtOFzvwDhJqf/uxV9csyDYajnqpPzW800fOZJIr9+Moqc632K
	fci8PN/8G7CkCZgPYXAFXG9q8SFoofpdW/LOfObcGtrBYTIL7ys251QiHccC2N1ZrGVb+hsmnGH
	Jr1cOoDEEVh9fQ5SzrD+2arLQIAGJVcvssKy
X-Received: by 2002:a05:600c:e555:10b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc1355481fmr22871875e9.26.1796849312074;
        Wed, 09 Dec 2026 12:48:32 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9042:bb82:1baa:def2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a04102dsm10415955e9.7.2026.12.09.12.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:48:31 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Jason Xing <kerneljasonxing@gmail.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] relay: set buf->cpu before relay_open_buf() can fail
Date: Wed,  9 Dec 2026 21:48:06 +0100
Message-ID: <20261209204816.1053890-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209.relay-buf-cpu-v1@kernel-lab>
References: <20261209.relay-buf-cpu-v1@kernel-lab>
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

The two reproducers mentioned in the patch. Both need root, at least two
CPUs, debugfs, CONFIG_FAULT_INJECTION with FAILSLAB, FAIL_PAGE_ALLOC and
FAULT_INJECTION_DEBUG_FS, CONFIG_BLK_DEV_IO_TRACE and CONFIG_BLK_DEV_LOOP;
the second one also CONFIG_HOTPLUG_CPU. Build with
gcc -static -O2 -Wall -o <name> <name>.c

1) relay-stale-trace0.c - failed BLKTRACESETUP leaves trace0 behind.
   Before the fix (QEMU, 2 CPUs):

  device loop0, 2 CPUs
  n=28: BLKTRACESETUP failed (Input/output error), but /sys/kernel/debug/block/loop0/trace0 was left behind
  next BLKTRACESETUP without fault injection: Input/output error
  REPRODUCED

2) relay-hotplug-null.c - failed CPU online clears CPU 0's buffer of a
   live channel; before the fix this ends in the KASAN null-ptr-deref
   quoted in the patch, after it every iteration survives.

---8<--- relay-stale-trace0.c ---8<---
// Reproducer: relay_open() failure on CPU >= 1 leaves the CPU 0 buffer file behind.
//
// relay_open_buf() frees a half-built buffer with relay_destroy_buf() before buf->cpu is
// set, so buf->cpu is still 0 and relay_destroy_buf() clears chan->buf[0] - the pointer
// to the already created CPU 0 buffer. relay_open()'s cleanup loop then skips CPU 0: its
// debugfs file ("trace0" for blktrace) and its memory are leaked. Every later
// BLKTRACESETUP on that disk fails with EIO ("'trace0' already exists") until reboot.
//
// Trigger: fault injection (fail-nth) on each allocation of BLKTRACESETUP in turn until
// a failed setup leaves trace0 behind. Needs root, >= 2 online CPUs, debugfs,
// CONFIG_FAULT_INJECTION + FAILSLAB + FAIL_PAGE_ALLOC + FAULT_INJECTION_DEBUG_FS,
// CONFIG_BLK_DEV_IO_TRACE, CONFIG_BLK_DEV_LOOP.
//
// Build: gcc -static -O2 -Wall -o relay-stale-trace0 relay-stale-trace0.c
// Exit:  0 = reproduced, 1 = not reproduced, 2 = setup error
#include <errno.h>
#include <fcntl.h>
#include <linux/blktrace_api.h>
#include <linux/fs.h>
#include <linux/loop.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

#define DBG "/sys/kernel/debug"

static int fail_fd, kmsg_fd = -1;

static void die(const char *what)
{
	perror(what);
	exit(2);
}

static void put(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);

	if (fd < 0 || write(fd, val, strlen(val)) < 0)
		die(path);
	close(fd);
}

/* marker in dmesg: maps fault-injection stack traces to n */
static void mark(const char *fmt, ...)
{
	va_list ap;

	if (kmsg_fd < 0)
		return;
	va_start(ap, fmt);
	vdprintf(kmsg_fd, fmt, ap);
	va_end(ap);
}

static void arm(int n)
{
	char buf[16];
	int len = snprintf(buf, sizeof(buf), "%d", n);

	/* a still-armed countdown can hit this write's own copy_from_user (EFAULT): retry */
	for (int tries = 0; pwrite(fail_fd, buf, len, 0) != len; tries++)
		if (errno != EFAULT || tries > 3)
			die("fail-nth");
}

static int consumed(void)
{
	char buf[16] = { 0 };

	if (pread(fail_fd, buf, sizeof(buf) - 1, 0) < 0)
		return 1;	/* the read itself was hit: the fault fired */
	return atoi(buf) == 0;
}

/* attach a fresh 16 MiB backing file to a free loop device */
static int setup_loop(char *name, size_t len)
{
	int ctl = open("/dev/loop-control", O_RDWR);
	int nr = ctl < 0 ? -1 : ioctl(ctl, LOOP_CTL_GET_FREE);
	int img = open("/tmp/relay-repro.img", O_RDWR | O_CREAT | O_TRUNC, 0600);
	char path[32];
	int fd;

	if (nr < 0 || img < 0 || ftruncate(img, 16 << 20))
		die("loop setup");
	snprintf(path, sizeof(path), "/dev/loop%d", nr);
	fd = open(path, O_RDWR);
	if (fd < 0 || ioctl(fd, LOOP_SET_FD, img))
		die(path);
	snprintf(name, len, "loop%d", nr);
	return fd;
}

int main(int argc, char **argv)
{
	int max = argc > 1 ? atoi(argv[1]) : 200;
	char dev[16], trace0[96];
	int fd;

	if (sysconf(_SC_NPROCESSORS_ONLN) < 2) {
		fprintf(stderr, "need >= 2 online CPUs\n");
		return 2;
	}
	if (access(DBG "/block", F_OK))
		mount("debugfs", DBG, "debugfs", 0, NULL);

	/* like syzbot: let GFP_KERNEL allocations fail, no stack trace per fault */
	put(DBG "/failslab/ignore-gfp-wait", "N");
	put(DBG "/fail_page_alloc/ignore-gfp-wait", "N");
	put(DBG "/fail_page_alloc/ignore-gfp-highmem", "N");
	put(DBG "/fail_page_alloc/min-order", "0");

	fd = setup_loop(dev, sizeof(dev));
	snprintf(trace0, sizeof(trace0), DBG "/block/%s/trace0", dev);
	fail_fd = open("/proc/thread-self/fail-nth", O_RDWR);
	if (fail_fd < 0)
		die("/proc/thread-self/fail-nth");
	kmsg_fd = open("/dev/kmsg", O_WRONLY);
	printf("device %s, %ld CPUs\n", dev, sysconf(_SC_NPROCESSORS_ONLN));

	for (int n = 1; n <= max; n++) {
		struct blk_user_trace_setup buts = {
			.act_mask = 0xffff, .buf_size = 4096, .buf_nr = 2,
		};
		int ret, err, hit;

		mark("relay-repro: n=%d\n", n);
		arm(n);
		ret = ioctl(fd, BLKTRACESETUP, &buts);
		err = errno;
		hit = consumed();
		arm(0);

		if (!ret) {
			/* the fault (if any) did no harm: tear down and try the next site */
			ioctl(fd, BLKTRACETEARDOWN, 0);
			if (!hit)
				break;	/* fewer than n allocations on this path */
			continue;
		}
		if (access(trace0, F_OK) == 0) {
			printf("n=%d: BLKTRACESETUP failed (%s), but %s was left behind\n",
			       n, strerror(err), trace0);
			ret = ioctl(fd, BLKTRACESETUP, &buts);
			printf("next BLKTRACESETUP without fault injection: %s\n",
			       ret ? strerror(errno) : "ok (?)");
			printf("REPRODUCED\n");
			return 0;
		}
	}
	printf("not reproduced (no failed setup left %s behind)\n", trace0);
	return 1;
}
---8<--- relay-hotplug-null.c ---8<---
// Test the CPU-hotplug variant of the relay_open_buf() buf->cpu bug.
//
// relay_prepare_cpu() (CPUHP_RELAY_PREPARE, runs in the context of the task that writes
// "1" to /sys/devices/system/cpu/cpuN/online) calls relay_open_buf() for the new CPU of
// every open channel. If that fails after relay_create_buf(), relay_destroy_buf() clears
// chan->buf[0] (buf->cpu still 0) of a LIVE channel. The next relay_reserve() on CPU 0
// (blktrace event) would then dereference NULL.
//
// Per n: cpu1 offline -> BLKTRACESETUP (channel has only a CPU 0 buffer) -> fail the n-th
// allocation while onlining cpu1 -> if onlining failed: BLKTRACESTART, I/O pinned to CPU 0,
// STOP, TEARDOWN. A NULL deref here = bug confirmed (vm-exec reports the crash).
//
// Build: gcc -static -O2 -Wall -o relay-hotplug-null relay-hotplug-null.c
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/blktrace_api.h>
#include <linux/fs.h>
#include <linux/loop.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <unistd.h>

#define DBG "/sys/kernel/debug"
#define CPU1 "/sys/devices/system/cpu/cpu1/online"

static int fail_fd, kmsg_fd = -1;

static void die(const char *what)
{
	perror(what);
	exit(2);
}

static void put(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);

	if (fd < 0 || write(fd, val, strlen(val)) < 0)
		die(path);
	close(fd);
}

static void arm(int n)
{
	char buf[16];
	int len = snprintf(buf, sizeof(buf), "%d", n);

	for (int tries = 0; pwrite(fail_fd, buf, len, 0) != len; tries++)
		if (errno != EFAULT || tries > 3)
			die("fail-nth");
}

static int consumed(void)
{
	char buf[16] = { 0 };

	if (pread(fail_fd, buf, sizeof(buf) - 1, 0) < 0)
		return 1;
	return atoi(buf) == 0;
}

static int setup_loop(char *path, size_t len)
{
	int ctl = open("/dev/loop-control", O_RDWR);
	int nr = ctl < 0 ? -1 : ioctl(ctl, LOOP_CTL_GET_FREE);
	int img = open("/tmp/relay-hp.img", O_RDWR | O_CREAT | O_TRUNC, 0600);
	int fd;

	if (nr < 0 || img < 0 || ftruncate(img, 16 << 20))
		die("loop setup");
	snprintf(path, len, "/dev/loop%d", nr);
	fd = open(path, O_RDWR);
	if (fd < 0 || ioctl(fd, LOOP_SET_FD, img))
		die(path);
	return fd;
}

/* direct writes from CPU 0, so blktrace events are recorded via CPU 0's relay buffer */
static void io_on_cpu0(const char *path)
{
	static char blk[4096] __attribute__((aligned(4096)));
	cpu_set_t set;
	int fd;

	CPU_ZERO(&set);
	CPU_SET(0, &set);
	sched_setaffinity(0, sizeof(set), &set);
	fd = open(path, O_WRONLY | O_DIRECT);
	for (int i = 0; fd >= 0 && i < 32; i++)
		if (pwrite(fd, blk, sizeof(blk), (off_t)i * sizeof(blk)) < 0)
			break;
	if (fd >= 0) {
		fsync(fd);
		close(fd);
	}
}

int main(int argc, char **argv)
{
	int max = argc > 1 ? atoi(argv[1]) : 400;
	int cpu1, fd, failed_onlines = 0;
	char dev[32];

	if (access(DBG "/block", F_OK))
		mount("debugfs", DBG, "debugfs", 0, NULL);
	put(DBG "/failslab/ignore-gfp-wait", "N");
	put(DBG "/fail_page_alloc/ignore-gfp-wait", "N");
	put(DBG "/fail_page_alloc/ignore-gfp-highmem", "N");
	put(DBG "/fail_page_alloc/min-order", "0");
	if (!getenv("KEEP_VERBOSE")) {	/* KEEP_VERBOSE=1: keep stack traces per fault */
		put(DBG "/failslab/verbose", "0");
		put(DBG "/fail_page_alloc/verbose", "0");
	}

	fd = setup_loop(dev, sizeof(dev));
	cpu1 = open(CPU1, O_RDWR);
	fail_fd = open("/proc/thread-self/fail-nth", O_RDWR);
	kmsg_fd = open("/dev/kmsg", O_WRONLY);
	if (cpu1 < 0 || fail_fd < 0)
		die("open");
	printf("device %s\n", dev);

	for (int n = 1; n <= max; n++) {
		struct blk_user_trace_setup buts = {
			.act_mask = 0xffff, .buf_size = 4096, .buf_nr = 4,
		};
		int ret, err, hit;

		if (pwrite(cpu1, "0", 1, 0) < 0)	/* no-op if already offline */
			die("cpu1 offline");
		if (ioctl(fd, BLKTRACESETUP, &buts)) {
			printf("n=%d: BLKTRACESETUP failed: %s\n", n, strerror(errno));
			return 2;
		}
		if (kmsg_fd >= 0)
			dprintf(kmsg_fd, "relay-hp: n=%d\n", n);
		arm(n);
		ret = pwrite(cpu1, "1", 1, 0);
		err = errno;
		hit = consumed();
		arm(0);

		if (ret == 1) {
			ioctl(fd, BLKTRACETEARDOWN, 0);
			if (!hit)
				break;	/* fewer than n allocations when onlining */
			continue;
		}
		failed_onlines++;
		printf("n=%d: cpu1 online failed (%s); tracing on CPU 0 ...\n", n, strerror(err));
		fflush(stdout);
		ioctl(fd, BLKTRACESTART, 0);
		io_on_cpu0(dev);
		ioctl(fd, BLKTRACESTOP, 0);
		ioctl(fd, BLKTRACETEARDOWN, 0);
		printf("n=%d: survived\n", n);
		fflush(stdout);
	}
	if (pwrite(cpu1, "1", 1, 0) < 0)
		perror("cpu1 online");
	printf("done, %d failed onlines, no crash\n", failed_onlines);
	return 0;
}
