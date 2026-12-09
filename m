Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834315;
	b=SndLwhJKpboYayg3woC1MhdiaK4IeEGnkqA/Ij3Rhl9dTG6aHETc1HbkD77cFbu+blW3
	 0iEbyKdwtPe6K4Rnw4S5KuwiZZ/wYkjrH4fGzaV0m0SujckDwCK0xbYjOS0f8miAFdz66
	 Tc5N/VLj+FVLXNGXr62/WAVf/Xe0QyttMsZ2UPyj/7J5uzJmgCYpoSYvoR23IjfhW35QN
	 u9OvpjBy67ras1Iw9UrJqbDundR/bSLqP/cDsOTS01ZlABWW7UAdCNYMEc4RN5shR/itg
	 MuHuLoir/+Q+ysqsz7paSOqulJmCTIR3bKzYgVXNVNHltoRtdssp7KHwXx5Ww6I1vvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=x8sfVaCiLV6zQguCEYQGRQaTsd3KVMz7c2+aAl2Tsrk=;
	b=ouQZBQxojgBDaFc7dsew4+pZ1UVNKLHWWP6dKC3K9G0FWj08HC1IpNePm+9l45mBleDQ
	 2p7/2mtB29qho4x249KRhHHeaJlq1b2+e6y+9UYDMESsCnne5o2zj/Mh2VnQ9J7cprBXV
	 i6keU6s6pOgRvOxTKNxlNQMmp0nj1tjJ21iSgKdgEk1xopeqxCk79z7VC/2yc+BpKzawZ
	 sgEUFUEb2R3PxK6nxL7VAWmIybz7SgODUWnzi04T/O6TvhYTVvlCzbmpFuEjB8ciSJ50h
	 hYetelkyidynwOB0G130jQY7S08te1u7qw3yMoxAbX4qEw26+YR3w9aPm8OoMR2C01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bp89uGNt;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95256606A335
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 16:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95256606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bp89uGNt
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so527197a91.3
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 08:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834315; x=1797439115; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8sfVaCiLV6zQguCEYQGRQaTsd3KVMz7c2+aAl2Tsrk=;
        b=bp89uGNtVHjzncnz3KDJeqm0qXrbcExy+CAuxlmPEpzHVtNvF4Gf2BK8/vzxsYFchX
         RTVur6KupjVU3lhkrf0LNDfwn+VfL7FNwenI6aBaqqaetebjX3VMRD79gziqMEjqog2c
         uk+ek573BeQmcmaYRZetPtDuQrt5/Xjf2jHqfv3VhRDufI9hQGdZV7cXWITVh37Dh/iY
         tMI54rwfWkSoTGdv/sMy3CmnaEDvZ/bv8LVU9Q2rrM69E8QRhdGvsr2u3TknMvt91uTD
         SGGN9xb5QzYjMeo1udrHpWqPtRwGzK5C53sceh2uUYN/4Ri7nxsLeQWLvruH9Dlwb2hP
         v57A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834315; x=1797439115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8sfVaCiLV6zQguCEYQGRQaTsd3KVMz7c2+aAl2Tsrk=;
        b=iAYFzqXypjikyq9prNd1wbZIS7/KPp5VINkfTiKDfXZDUOftK9IgXtE0HiQ8mS3I1r
         dxgt2X87F+GmJ6GzZzHy5PwDvAh7Y37plJouZUrKNpAhWSu/oTd+n2dZFOxB/K7MBCZA
         aBXI4GotVLW0GlKcUdSLUqFjvIMr0TxbZHi6dPGsMVDEa2EkKKie9NrnmaTu0+wjL7Fd
         yuCkYxMgLqEmG0sqjsR1CYgbyVJjhIwmwZ68AgQ1ihaBOOvLdWqUZq5vKXtFqkPhaOit
         O25SyHo/+tZ1aBwUQVKpfR+0oeqrEIAEeo0VS/YdNVraiTESLx+3o64rLU9tcL6PioI0
         zmAA==
X-Forwarded-Encrypted: i=1; AL+hErFlFwvs4MHjLuBlR51Zw8PzOgcRHB8hSJuFO41B+YzzK3MyX+Zkqmxh57QIbghCsR2U4H6FZ72F0KAs3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzzBqmFgdvz3oRH9evoReRPEHF8NZQwjPOT2hMtsEa/zLG+RLC
	vVPtv+V1Y4mFft2JnLZK9yPsAP0VKUiJUbWeH2EefFwkcMzADP1x+kU+pP9tUSRAyDH+HTw6WoO
	mOpWTg3AEqegFHJv/UuxDPA==
X-Received: from pjro16.prod.google.com ([2002:a17:90a:b890:b0:3b5:28a:10c4])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2884:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b86f4f3757mr3376019a91.58.1796834314696;
 Wed, 09 Dec 2026 08:38:34 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:21 +0000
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
Message-ID: <20261209163830.476066-2-jthoughton@google.com>
Subject: [PATCH v3 1/9] xtensa, nios2: Don't use __copy_{from,to}_user() in __{get,put}_user()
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
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

Architectures that don't define __get_kernel_nofault() or
arch_get_kernel_nofault() use the generic fallback in
include/linux/uaccess.h, which accesses *kernel* addresses with
__get_user() and __put_user(). That relies on __get_user() and
__put_user() being raw accessors, i.e. plain fixup-protected loads and
stores with no extra checks that only make sense for user memory.

xtensa and nios2 use this fallback, but don't quite meet that: on
xtensa, 8-byte __get_user() and __put_user() are implemented with
__copy_from_user() and __copy_to_user(), and on nios2, __put_user() of
any size other than 1, 2 or 4 bytes (i.e. 8-byte puts) uses
__copy_to_user(). __copy_{from,to}_user() do more than a plain copy: they
inject failures with CONFIG_FAULT_INJECTION_USERCOPY, check the kernel
object size with CONFIG_HARDENED_USERCOPY, and, with a later patch in
this series, refuse and warn on user accesses when current->mm is NULL.

As neither architecture selects HAVE_EFFICIENT_UNALIGNED_ACCESS,
copy_from_kernel_nofault() and copy_to_kernel_nofault() use 8-byte
accesses when both pointers are 8-byte aligned, so kernel nofault
accesses (used e.g. by d_path() and print_worker_info()) end up in
__copy_{from,to}_user() on kernel addresses. With the NULL mm check,
copy_from_kernel_nofault() would then fail on valid kernel memory when
called from kernel threads.

Use raw_copy_{from,to}_user() instead, as asm-generic's
__get_user_fn()/__put_user_fn() do, and as nios2 already does for 8-byte
gets (__get_user_8()). This only drops the extra checks and KASAN/KCSAN
instrumentation for 8-byte accesses, making them consistent with the 1,
2 and 4-byte cases, which are plain inline asm.

The fallback itself is fine and is still needed: it's used by alpha,
arc, csky, hexagon, microblaze, nios2, openrisc, sh, sparc and xtensa.
Of those, only xtensa and nios2 have __get_user()/__put_user() that
aren't raw. The others use either asm-generic's, which call
raw_copy_{from,to}_user(), or inline asm for all sizes. The remaining
architectures (arm, arm64, loongarch, m68k, mips, parisc, powerpc,
riscv, s390, um and x86) define their own __get_kernel_nofault() or
arch_get_kernel_nofault(), which don't use __get_user()/__put_user() or
__copy_{from,to}_user().

Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/nios2/include/asm/uaccess.h  | 2 +-
 arch/xtensa/include/asm/uaccess.h | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/nios2/include/asm/uaccess.h b/arch/nios2/include/asm/uaccess.h
index 5e6e05cc6efc..f20f11bd21dc 100644
--- a/arch/nios2/include/asm/uaccess.h
+++ b/arch/nios2/include/asm/uaccess.h
@@ -161,7 +161,7 @@ do {									\
 	default:							\
 		/* XXX: This looks wrong... */				\
 		__pu_err = 0;						\
-		if (__copy_to_user(__pu_ptr, &(__pu_val),		\
+		if (raw_copy_to_user(__pu_ptr, &(__pu_val),		\
 			sizeof(*__pu_ptr)))				\
 			__pu_err = -EFAULT;				\
 		break;							\
diff --git a/arch/xtensa/include/asm/uaccess.h b/arch/xtensa/include/asm/uaccess.h
index 6538a29a2bbd..30c8805d1c83 100644
--- a/arch/xtensa/include/asm/uaccess.h
+++ b/arch/xtensa/include/asm/uaccess.h
@@ -76,7 +76,7 @@ do {									\
 	case 4: __put_user_asm(x, ptr, retval, 4, "s32i", __cb); break;	\
 	case 8: {							\
 		     __typeof__(*ptr) __v64 = x;			\
-		     retval = __copy_to_user(ptr, &__v64, 8) ? -EFAULT : 0;	\
+		     retval = raw_copy_to_user(ptr, &__v64, 8) ? -EFAULT : 0;	\
 		     break;						\
 	        }							\
 	default: __put_user_bad();					\
@@ -176,7 +176,7 @@ do {									\
 	case 4: __get_user_asm(x, ptr, retval, 4, "l32i", __cb);  break;\
 	case 8: {							\
 		u64 __x;						\
-		if (unlikely(__copy_from_user(&__x, ptr, 8))) {		\
+		if (unlikely(raw_copy_from_user(&__x, ptr, 8))) {	\
 			retval = -EFAULT;				\
 			(x) = (__typeof__(*(ptr)))0;			\
 		} else {						\
-- 
2.56.1.987.g2ec0ab4260-goog

