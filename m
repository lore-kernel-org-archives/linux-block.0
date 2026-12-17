Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495991;
	b=fgi78Qf0UrLF0mWvr6/rTR5iHPspRC82r3LcVF8LvM0CC38I869w86+nmCLRNns5Mt5y
	 Vmw9sBcjY2YL5H3EonV6fvBucN851M8b7TaEyVLTPXKuh0QDU6QVzOGthX1SJnA5s38Jn
	 AhYv2yUuGVbcXAFdKUydUKKZQQIo7kHYe35kcY2jq9JQd45vLEa8aCADKLu1YzVCeH1ZE
	 7GG+w4qHutJj0aCv/JQrO9dOghGyu0JQIK6UnUc9C61aH/wIJNcIrOlLVzvGqmZV8lJn4
	 g6QYCQpW0w73lk4mugkuWo42NpTyE2mzY5sqIarPsZ9He59Ewvsf2FLys1QmsxHudnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=24GtaHab12WdPulimVqGVeje14E/538pnXabPjGGSls=;
	b=YI2/wxi+QYI8Af9JDyBg0NTB/gdHavU0ybeHbcguON+sQ2i18iuBKHFalqjHdjTFs1Y+
	 KZF2pyBPbTDa2KX9Jjb/Ln9Pp/oRq7TiasvpMF5AZdslDCE/nt+4Sk6pHM6kgnKThWmHT
	 zx6ZCrLHeSdSvF+KQIdyWpJbTMfYb7MMjowGvvlP8rhwNeRGZOr4l7gt7EdiuVgFZv8FL
	 nboGqRJGry3FRpoPiJ5Doq+NPIaX8N8nUvxTWMZf/sIV8c1E+0MThOFTMn6vZ+McXUZSi
	 fuvZGdJy4Yvjrv9cGItr3sVbCMOBDldlaeJKaAttRuHTGgrIolvonAN/Wxf1/AZEJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yH878Q/4";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441B6606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yH878Q/4
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so228576b3a.2
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 00:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495991; x=1798100791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=24GtaHab12WdPulimVqGVeje14E/538pnXabPjGGSls=;
        b=yH878Q/4fwYJ0c1xRucsDHmXBmVZLaCZSvXjWfKRArv+t0BSNblv2VWz+ugN+WJHDm
         nd+T1Yk+qLfNTII8StmhIZWBPRDEmRBdy7HtdCI53fPnWwSea8Nu8CRu8T7m+8gxE5vN
         cEoF9eq3g7BPd240u9o+Of35UgPeBN8Zr0CECNnrIRSJP3jUWCFnEWyEckcuHTtzMrap
         Y5FVT6MdvXBAWlUaDCvAoUPR8AIlFBNz0AeK8DEDLaqPaulqUZ3ar43ba4wLLSmNzS24
         91bZd58WpLiGwb9r82ZjTJZ8Tia35HIlVUbRIX8L0wC5HisnfHmO7xAZb6+YzWiaVhOo
         3cFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495991; x=1798100791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24GtaHab12WdPulimVqGVeje14E/538pnXabPjGGSls=;
        b=wMiR5qXBEXd8RYFOrSZqleTTmhWx3W1n1F95iYCqxolBSes+LTSx8GOrwlfzzqK3wV
         JSk1cOmi7EvcMvVUmZaxIjeSfGxIa8Dq6/flp2fIUmcx8Dpj03HSos4UeT/dGCiHNvAZ
         JPuXjEbrZonGLH1hZBxySI+h8wL4xt1ywn8x4QZHT9s8j0HiacsGTHiCcmpGqg0XX+/k
         WBPEKKBIxAIawfMGyHI/nHy9tsCXnP4kvYeUeznctqozVXKnHqBfvWVJacc9Tn3TfUr0
         j8LEMI3VxGdHqmtQiME5sLwOPzmrw8qf7xzmURIxFsq62GX/XBpybaL4FakX5auumkLC
         PRhg==
X-Forwarded-Encrypted: i=1; AL+hErE2a+mSiwkxnmm/gQlvgpuDp/J0vHuChbJTOdL1yVMi1al8keGn3oMQ0JF4HqPbRktfqpLEu0zZP81VJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEA404EYSSDU0yunT6ZeNKoSVgfBC0Xyx0APK3No19Nd+uonwJo
	dbHW0tSUje0WAMNtSlL45BFCVnXTsyeBCZG+qh6v5djp8D+CKhV9atQ=
X-Gm-Gg: AZFdTZdPF3L3jKRBTG2fQOf7YKl0H3eJUi3vmLgOyJYnwalxBpAG5KqXrrH5+Fz6IwB
	SEIM4H30WXSy7i/23UzgaJmdrIkZhjtVfkvA2ub8RvNg05+DYSM5sDZKucXfySgjd9WQLlZm9cC
	OpCI5BI8nLaSoZ7bjuv9t5FjqERfPVmDdtqQXRx3UitB02FTBK/euy2DVQvZFfLsKs/hfjLvzzC
	FW4gcz1Y49ERaHjUuxvwv5nUVfC/MngBF8yN13YL/cJxJsrL6OnooJYpxR8dZOY+QUzS0iknXKZ
	BJcIAEPEFUdfHK7LtmOcM8+HQWjgYtUHk49czJROq3Qq3YdAzbGxopNjSIT33+moDDlRkEg/z6f
	AbhjSyPY1mnJQuKopoVomuuiE1/1RiyFN79YnzZ+Gpc30gngHemEw79tLvyyr3bHJuyL/gZ/7tl
	P8qZvjzKsBndcnp16YJjBUNDEXjY4Eo6QwM0u4T8BwI//cE0m0qfmZCaNwUEg/39h4jChMFknqr
	VWXEeb95Sh8tI9Ift/7YDLFwgYYP3dM/ThyIqOwNimSf1k5j6xc7H+PwdFtsrx+fMEtRKvxc/mL
	+oQex1MCNLb38MvlizpsSkXgGD54s8zc3C+Q9zb4TKNBOfFeF6MxYOWoKGtU+oQSN5WUmSTfxys
	q3mCewuld0nnocZ/e
X-Received: by 2002:a05:6a00:22cf:b0:8e1:e102:56d6 with SMTP id d2e1a72fcca58-8f2108250c3mr917770b3a.46.1797495990253;
        Thu, 17 Dec 2026 00:26:30 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f1d20c3750sm1557266b3a.27.2026.12.17.00.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:26:29 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [BUG] drbd: task hung in adm_del_resource() on concurrent resource down/del
Date: Thu, 17 Dec 2026 16:26:10 +0800
Message-Id: <20261217082610.848-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

Hi DRBD and block maintainers,

While fuzzing linux-next (next-20261211, 7.4.0-rc6-next-20261211, with the
DRBD 9 rework series including commits 0375d719bbc3 and 4e54202c982a), we
found a reliably reproducible hung task in adm_del_resource() when two
threads concurrently tear down the same resource via DRBD2 netlink
commands (e.g., DRBD2_CMD_RESOURCE_DOWN / DRBD2_CMD_RESOURCE_DEL).

Root cause
==========

In drivers/block/drbd/drbd_nl.c, adm_del_resource() calls
drbd_flush_workqueue(&resource->work) before checking whether the resource
has already been marked R_UNREGISTERED:

  static enum drbd_ret_code adm_del_resource(struct drbd_resource *resource)
  {
          ...
          drbd_flush_workqueue(&resource->work);       /* <--- blocks forever */

          mutex_lock(&resources_mutex);
          err = ERR_RES_NOT_KNOWN;
          if (test_bit(R_UNREGISTERED, &resource->flags))
                  goto out;
          ...
          set_bit(R_UNREGISTERED, &resource->flags);
          list_del_rcu(&resource->resources);
          ...
          call_rcu(&resource->rcu, drbd_reclaim_resource);
          ...
          if (list_empty(&drbd_resources))
                  synchronize_rcu();
          return NO_ERROR;
  }

When two threads race DRBD2_CMD_RESOURCE_DOWN (or DRBD2_CMD_RESOURCE_DEL)
on the same resource "r0":

1. Both Thread A and Thread B pass drbd2_pre_doit() / drbd_adm_prepare()
   before R_UNREGISTERED is set and acquire a reference to "r0".
2. Thread A acquires resource->adm_mutex and resource->conf_update, enters
   adm_del_resource(), sets R_UNREGISTERED, unlinks "r0" from
   drbd_resources, queues drbd_reclaim_resource() via call_rcu(), and
   (when "r0" is the last resource) waits in synchronize_rcu().
3. drbd_reclaim_resource() calls drbd_thread_stop_nowait(&resource->worker),
   terminating the resource worker thread ("drbd /unregistered/r0:
   Terminating worker thread").
4. Thread A releases resource->conf_update and resource->adm_mutex.
5. Thread B acquires the locks and enters adm_del_resource(). Because
   drbd_flush_workqueue(&resource->work) runs before testing
   R_UNREGISTERED, Thread B queues a completion item onto the already
   terminated worker thread and blocks indefinitely in
   wait_for_completion() while holding genetlink cb_lock (read),
   resource->adm_mutex, and resource->conf_update.

Kernel log
==========

Reproduced on 7.4.0-rc6-next-20261211 with hung_task_timeout_secs=10:

[  168.264726] [   T9393] drbd r0: Starting worker thread (node-id 0)
[  168.270837] [   T9557] drbd /unregistered/r0: Terminating worker thread
[  168.271741] [   T9563] drbd /unregistered/r0: Terminating worker thread
[  168.272336] [   T9560] drbd /unregistered/r0: Terminating worker thread
[  188.539104] [     T35] INFO: task repro_drbd2_hun:9564 blocked for more than 10 seconds.
[  188.539272] [     T35]       Not tainted 7.4.0-rc6-next-20261211 #1
[  188.539280] [     T35] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[  188.539286] [     T35] task:repro_drbd2_hun state:D stack:27128 pid:9564  tgid:9393  ppid:9390   task_flags:0x400140 flags:0x00080800
[  188.539325] [     T35] Call Trace:
[  188.539376] [     T35]  <TASK>
[  188.539386] [     T35]  __schedule+0x1491/0x76a0
[  188.540178] [     T35]  schedule+0xe7/0x2d0
[  188.540194] [     T35]  schedule_timeout+0x245/0x280
[  188.540301] [     T35]  __wait_for_common+0x2f8/0x520
[  188.540385] [     T35]  drbd_flush_workqueue+0xa9/0xe0
[  188.540754] [     T35]  adm_del_resource+0x21/0x4a0
[  188.540783] [     T35]  drbd_adm_down+0x81b/0x950
[  188.540909] [     T35]  drbd2_do+0x63/0x230
[  188.540938] [     T35]  genl_family_rcv_msg_doit+0x1ff/0x2f0
[  188.541380] [     T35]  genl_rcv_msg+0x532/0x7e0
[  188.541496] [     T35]  netlink_rcv_skb+0x147/0x430
[  188.541565] [     T35]  genl_rcv+0x28/0x40
[  188.541583] [     T35]  netlink_unicast+0x665/0x960
[  188.541614] [     T35]  netlink_sendmsg+0x9be/0xfd0
[  188.542045] [     T35]  __sys_sendto+0x4d9/0x530
[  188.542311] [     T35]  __x64_sys_sendto+0xe0/0x1c0
[  188.542353] [     T35]  do_syscall_64+0x112/0x740
[  188.542387] [     T35]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  188.542580] [     T35]  </TASK>
[  188.542588] [     T35]
                          Showing all locks held in the system:
[  188.542620] [     T35] locks held by khungtaskd/35: 1, on CPU#1:
[  188.542644] [     T35]  #0: ffffffff8e3cec40 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x36/0x1c0
[  188.542774] [     T35] locks held by repro_drbd2_hun/9564: 3, last CPU#0:
[  188.542829] [     T35]  #0: ffffffff9014b248 (cb_lock){++++}-{4:4}, at: genl_rcv+0x19/0x40
[  188.542854] [     T35]  #1: ff11000022b5c350 (&resource->adm_mutex){+.+.}-{4:4}, at: drbd_adm_down+0xb1/0x950
[  188.542877] [     T35]  #2: ff11000022b5c2c8 (&resource->conf_update){+.+.}-{4:4}, at: drbd_adm_down+0x813/0x950

Reproducer
==========

Compile with: gcc -O2 -pthread repro_drbd2_hung.c -o repro_drbd2_hung
Run as root; typically hangs within < 1 second:

```c
#define _GNU_SOURCE
#include <errno.h>
#include <linux/genetlink.h>
#include <linux/netlink.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

#define DRBD2_CMD_RESOURCE_NEW   1
#define DRBD2_CMD_RESOURCE_DOWN  5

#define DRBD2_A_CONTEXT               1
#define DRBD2_A_RESOURCE_OPTS         7
#define DRBD2_A_CONTEXT_RESOURCE_NAME 1
#define DRBD2_A_RESOURCE_OPTS_NODE_ID 4

struct nl_buf {
	uint8_t data[4096];
	size_t len;
};

static void nl_init(struct nl_buf *b, uint16_t type, uint8_t cmd, uint32_t seq)
{
	memset(b, 0, sizeof(*b));
	struct nlmsghdr *nlh = (struct nlmsghdr *)b->data;
	nlh->nlmsg_type = type;
	nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
	nlh->nlmsg_seq = seq;
	struct genlmsghdr *gh = (struct genlmsghdr *)(b->data + NLMSG_HDRLEN);
	gh->cmd = cmd;
	gh->version = 1;
	b->len = NLMSG_HDRLEN + GENL_HDRLEN;
}

static void nl_put_attr(struct nl_buf *b, uint16_t type, const void *val, size_t vlen)
{
	struct nlattr *nla = (struct nlattr *)(b->data + b->len);
	nla->nla_type = type;
	nla->nla_len = NLA_HDRLEN + vlen;
	if (vlen)
		memcpy(b->data + b->len + NLA_HDRLEN, val, vlen);
	b->len += NLA_ALIGN(nla->nla_len);
}

static void nl_put_str(struct nl_buf *b, uint16_t type, const char *s)
{
	nl_put_attr(b, type, s, strlen(s) + 1);
}

static void nl_put_u32(struct nl_buf *b, uint16_t type, uint32_t v)
{
	nl_put_attr(b, type, &v, sizeof(v));
}

static size_t nl_nest_start(struct nl_buf *b, uint16_t type)
{
	size_t off = b->len;
	struct nlattr *nla = (struct nlattr *)(b->data + off);
	nla->nla_type = type | NLA_F_NESTED;
	nla->nla_len = NLA_HDRLEN;
	b->len += NLA_HDRLEN;
	return off;
}

static void nl_nest_end(struct nl_buf *b, size_t off)
{
	struct nlattr *nla = (struct nlattr *)(b->data + off);
	nla->nla_len = b->len - off;
}

static int nl_open(void)
{
	int fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_GENERIC);
	if (fd < 0)
		return -1;
	struct sockaddr_nl sa = { .nl_family = AF_NETLINK };
	if (bind(fd, (struct sockaddr *)&sa, sizeof(sa)) < 0) {
		close(fd);
		return -1;
	}
	return fd;
}

static int nl_send_recv(int fd, struct nl_buf *b, uint8_t *resp, size_t resp_cap)
{
	struct nlmsghdr *nlh = (struct nlmsghdr *)b->data;
	nlh->nlmsg_len = b->len;
	struct sockaddr_nl sa = { .nl_family = AF_NETLINK };
	if (sendto(fd, b->data, b->len, 0, (struct sockaddr *)&sa, sizeof(sa)) < 0)
		return -errno;
	ssize_t n = recv(fd, resp, resp_cap, 0);
	if (n < 0)
		return -errno;
	return (int)n;
}

static int get_genl_family_id(int fd, const char *name)
{
	struct nl_buf b;
	uint8_t resp[4096];
	nl_init(&b, GENL_ID_CTRL, CTRL_CMD_GETFAMILY, 1);
	nl_put_str(&b, CTRL_ATTR_FAMILY_NAME, name);
	int n = nl_send_recv(fd, &b, resp, sizeof(resp));
	if (n < (int)(NLMSG_HDRLEN + GENL_HDRLEN))
		return -1;
	struct nlmsghdr *nlh = (struct nlmsghdr *)resp;
	if (nlh->nlmsg_type == NLMSG_ERROR)
		return -1;
	size_t off = NLMSG_HDRLEN + GENL_HDRLEN;
	while (off + NLA_HDRLEN <= (size_t)n) {
		struct nlattr *nla = (struct nlattr *)(resp + off);
		if (nla->nla_len < NLA_HDRLEN)
			break;
		if ((nla->nla_type & NLA_TYPE_MASK) == CTRL_ATTR_FAMILY_ID)
			return *(uint16_t *)(resp + off + NLA_HDRLEN);
		off += NLA_ALIGN(nla->nla_len);
	}
	return -1;
}

struct worker_arg {
	int fam;
	uint32_t seq;
	pthread_barrier_t *bar;
};

static void *down_thread(void *arg)
{
	struct worker_arg *wa = arg;
	int fd = nl_open();
	if (fd < 0)
		return NULL;

	struct nl_buf b;
	uint8_t resp[4096];
	nl_init(&b, wa->fam, DRBD2_CMD_RESOURCE_DOWN, wa->seq);
	size_t nest = nl_nest_start(&b, DRBD2_A_CONTEXT);
	nl_put_str(&b, DRBD2_A_CONTEXT_RESOURCE_NAME, "r0");
	nl_nest_end(&b, nest);

	pthread_barrier_wait(wa->bar);
	nl_send_recv(fd, &b, resp, sizeof(resp));
	close(fd);
	return NULL;
}

int main(void)
{
	int fd = nl_open();
	if (fd < 0) {
		perror("nl_open");
		return 1;
	}

	int fam = get_genl_family_id(fd, "drbd2");
	if (fam < 0) {
		fprintf(stderr, "Failed to resolve drbd2 genl family\n");
		close(fd);
		return 1;
	}

	for (int iter = 1; iter <= 200; iter++) {
		struct nl_buf b;
		uint8_t resp[4096];
		nl_init(&b, fam, DRBD2_CMD_RESOURCE_NEW, iter * 10);
		size_t nest = nl_nest_start(&b, DRBD2_A_CONTEXT);
		nl_put_str(&b, DRBD2_A_CONTEXT_RESOURCE_NAME, "r0");
		nl_nest_end(&b, nest);
		nest = nl_nest_start(&b, DRBD2_A_RESOURCE_OPTS);
		nl_put_u32(&b, DRBD2_A_RESOURCE_OPTS_NODE_ID, 0);
		nl_nest_end(&b, nest);
		nl_send_recv(fd, &b, resp, sizeof(resp));

		pthread_barrier_t bar;
		pthread_barrier_init(&bar, NULL, 2);

		struct worker_arg a1 = { .fam = fam, .seq = iter * 10 + 1, .bar = &bar };
		struct worker_arg a2 = { .fam = fam, .seq = iter * 10 + 2, .bar = &bar };
		pthread_t t1, t2;

		pthread_create(&t1, NULL, down_thread, &a1);
		pthread_create(&t2, NULL, down_thread, &a2);
		pthread_join(t1, NULL);
		pthread_join(t2, NULL);
		pthread_barrier_destroy(&bar);
	}

	close(fd);
	return 0;
}
```

Best regards,
Yuyan Dang
