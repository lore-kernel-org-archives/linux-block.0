Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834319;
	b=NpHD2cnJh+8oxzxhhnZ7xEvtXYA5+HM4X4j86Oql0kBxEmuCryxGn4jXFFtYX/F1Rv7q
	 P7aifVt9JwiYDMYvSieanfkFlB4gOi+0DHhW+TMOiVLO1bEdknpMAeiBqpad6X7PjdGHQ
	 GpuqONLoLP9SkVEvSsf0vvNOTdYugT1FKWtkYqJB/HBdicM84ZU75UKe6AbR3FeauF1zm
	 LwSN0qSoChFH+JxZzdSHk0FHAlAiVO01zQr14ZTM+g8Q0wdqPEPfO5MzMF3FZuSvPiOM1
	 NOuJtjNhJQ+dkqdRUbO/tZB38sWnU+ug+dfecgCfOaxMkTmab7rciy5zHRNbZMNLh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=n1thK4Gy7BTfLDbBPv/OXqln1s9pjZLLAcE+x81kDi0=;
	b=wIVoOm3WDPVqEjlK/vYMiujaoZrPKYBPztn7W23W7ZZGCYTRuO0PQBHqAsOxbqTFrCg4
	 Ql/Z21FOURj7KEtNiYhc8xTI55JJLNCsKd5cWm1+bXpNrWyGgpGQxYRCclKmwFSNv7Nra
	 tQ6sDIQzFTpAtQVqMkmlmVCwXo2o/I05Cb9az3bUGWy5yWycMC42D13IO1SIZJVVP80in
	 J/d8RCNksIy7isZeQWlTdQ67tO/wxit/jNO6hpBRVTyeN3Qp5RfP+3P720+kEzifhSWKj
	 Z4eZiGepiZATs11zPPFyAHskgIQuEjodvE6ZIcXa+gDDes64bLyff2HH/qO0I6WUuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EL/BqwXr";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288E860A262A
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 16:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288E860A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EL/BqwXr
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1383389a91.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 08:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834318; x=1797439118; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1thK4Gy7BTfLDbBPv/OXqln1s9pjZLLAcE+x81kDi0=;
        b=EL/BqwXr3VzZz1xApkOa+mS1KeeaxLqq+I8+bNPvbwj5VHCTsoqke+o8iP/gWuhG8J
         Zqt6PoOryrBPIasalFWnWcJ6hvZX+MkcSRDtNniCc3sFKvC0OfPVXR+NtfQBqo3iUd9u
         hVg+mFUeblhFyBYtCw5ugacs+WKD1icj7uED3vYsByhRtf43YRrikyDPI7Fk3jYCgs8l
         OC7EUH+5KEYcK3UUdoonUPpSv4EOquYTrCly2b73XT9naomc2Ym9PlM13w54Covjehk3
         7QAPkw+hfrCV7JaWD1jI4GxorVCOrg2gXRQV0KQW/wBJGdHg0wC4NMAA9R7xkhuQ0EBY
         NXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834318; x=1797439118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1thK4Gy7BTfLDbBPv/OXqln1s9pjZLLAcE+x81kDi0=;
        b=nyEdlRZs6D1RWv0ASdW9ySy2xDZRev8t/SXqxkXs9At0I9uDL23g6QMcXTCx3CZQPE
         7HsjDzAkCDpC67dVVO773084B1BZNvA0fCsFbOdmiGUKr3o31eXUsPPOsbEgEA/fIOy+
         tQeIHlwV/nG6fSNO+Dxvfk2LU0FV991bBkhyf1GniT+0Bz2aLF3BfzckNVjTHfwzZLu2
         qEgoklkN06t7vyM5ohQcIrr4B8t9Ii37VEMLOgSc+XhrznfJKu/COl0+kiFIW8w63hQE
         YwFBbM2r3JN2zwzOOS5vQUmxKvHkHpGF/xgxDNudgNyzS4DHY/NDU31S3uS6rj8Uv4R4
         wP3g==
X-Forwarded-Encrypted: i=1; AL+hErG+rIH9l12IRS5AFKPJV9Bw9La6jwsmtRV0rH+vn+ph2banUuJVIS4i8p3ju3pUMFTQS8k0YtW9TgOx9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uElyrIkmYZcAYAofUGCY+gmcxZ4Ci2EIiX3fBA9jNqXuSn6B+oe
	o2LK9hIt0W28DQZsV8c0i1Ef7VP/IwUzW++T9UoG7H5uXVRPPYFORgbiFljLEStdsyzNeJy4bKd
	bzL0EQBaUBqDVJulB1xtOeA==
X-Received: from pjbbg17.prod.google.com ([2002:a17:90b:d91:b0:3b5:8012:67bd])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d43:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b86f57a0a3mr3593279a91.62.1796834318250;
 Wed, 09 Dec 2026 08:38:38 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:23 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-4-jthoughton@google.com>
Subject: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when current->mm
 is NULL
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sleepable BPF programs can run on behalf of a kernel thread, or of a
task that has already gone through exit_mm(). For example, bpf_wq
callbacks always run from a kworker, bpf_task_work callbacks queued late
enough run from exit_task_work(), lsm.s programs may be attached to
hooks reached from kernel threads or from exit_task_work() (e.g.
bpf_lsm_inode_free_security() when the final __fput() of an unlinked
file runs from delayed_fput() or from exit_task_work(), or
bpf_lsm_bprm_check_security() during a usermode helper's
kernel_execve()), and fentry.s programs may be attached to
error-injectable functions called from kernel threads (e.g.
btrfs_should_cancel_balance() from the btrfs-balance kthread).

In such contexts, bpf_copy_from_user(), bpf_copy_from_user_str() and
bpf_copy_from_user{,_str}_dynptr() (when reading from the current task)
call copy_from_user() or strncpy_from_user() without an mm. That access
does not reliably fail: the user half of the address space belongs to
whatever mm happens to be lazily loaded, if any, so the program may read
another task's memory.

As there is no user memory to read from in this case, fail with -EFAULT
without attempting the access.

Fixes: 07be4c4a3e7a ("bpf: Add bpf_copy_from_user() helper.")
Fixes: 65ab5ac4df01 ("bpf: Add bpf_copy_from_user_str kfunc")
Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
Cc: stable@vger.kernel.org
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Houghton <jthoughton@google.com>
---
Tested with a small bpf_wq reproducer: a SEC("syscall") program arms a
bpf_wq whose callback (which runs in a kworker) calls
bpf_copy_from_user() on an address in the loader. With the uaccess check
from later in this series but without this patch, that triggers the new
WARN from bpf_copy_from_user(); with this patch, the helper returns
-EFAULT without warning. I can turn this into a selftest under
tools/testing/selftests/bpf if that's useful.
---
 kernel/bpf/helpers.c     | 11 +++++++++--
 kernel/trace/bpf_trace.c |  4 ++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8dfe36..35f59fe203d8 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -660,7 +660,11 @@ const struct bpf_func_proto bpf_event_output_data_proto =  {
 BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
 	   const void __user *, user_ptr)
 {
-	int ret = copy_from_user(dst, user_ptr, size);
+	int ret = -EFAULT;
+
+	/* Sleepable programs may run without an mm, e.g. on kernel threads. */
+	if (likely(current->mm))
+		ret = copy_from_user(dst, user_ptr, size);
 
 	if (unlikely(ret)) {
 		memset(dst, 0, size);
@@ -3726,7 +3730,10 @@ __bpf_kfunc int bpf_copy_from_user_str(void *dst, u32 dst__sz, const void __user
 	if (unlikely(!dst__sz))
 		return 0;
 
-	ret = strncpy_from_user(dst, unsafe_ptr__ign, dst__sz - 1);
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user(dst, unsafe_ptr__ign, dst__sz - 1);
 	if (ret < 0) {
 		if (flags & BPF_F_PAD_ZEROS)
 			memset((char *)dst, 0, dst__sz);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51bb2f0..0279169a37af 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3594,6 +3594,8 @@ static __always_inline int copy_user_data_sleepable(void *dst, const void *unsaf
 	int ret;
 
 	if (!tsk) { /* Read from the current task */
+		if (unlikely(!current->mm))
+			return -EFAULT;
 		ret = copy_from_user(dst, (const void __user *)unsafe_src, size);
 		if (ret)
 			return -EFAULT;
@@ -3628,6 +3630,8 @@ static __always_inline int copy_user_str_sleepable(void *dst, const void *unsafe
 
 	if (tsk) {
 		ret = copy_remote_vm_str(tsk, (unsigned long)unsafe_src, dst, size, 0);
+	} else if (unlikely(!current->mm)) {
+		ret = -EFAULT;
 	} else {
 		ret = strncpy_from_user(dst, (const void __user *)unsafe_src, size - 1);
 		/* strncpy_from_user does not guarantee NUL termination */
-- 
2.56.1.987.g2ec0ab4260-goog

