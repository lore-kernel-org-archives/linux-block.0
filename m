Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834330;
	b=0QvTYtLYTkkZxzJWsHTt5G+P6UUBEZJTvy9KhSFDBuYckkKm1OiS87QfLtjv1rnyHC9A
	 eI99Tb32F0OIrplrBY8Ea9MvlHWLZCnp/K/fx8i2+gdJWASLZHUGAOaInvGyKaSNiAWyd
	 PmAJPIx8Kijl28lz4sFv0RalSj6nJJPLyleL48iXurUXzwCEoNTwzTsCZ883cW3a3Jmvh
	 oiBXRvDBeT/QoYTVUq+g+zB5ZMxCQnn2sRHaXXsnSPkG57Pr1V70YUYsQteHF3Boltsk8
	 6PWyFDZbxjc9h9/f/YAvzwfl9uEGPcmGxVFvVZVmLSOr7hCrW+xTlN7G4NcTpnNEZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
	b=uk1Lf3pLI1/6LXTO86VZ0qTKotAfvveoqUcE1WV4uALfYnlXLd802Pr9tKOrioWYDBkK
	 u+DKNNJbSKFaygacxV5DqSmWhoIiqhlh9kdquyeGxMnIHcqaiY+Iro4tx02EOIUjQE1n0
	 2GmoU2daInvXtAfARdvuHR/rr/OWwfw68ZRdmuXFHkejRqjDrO+Uidx9WtCDpwtOVPLSE
	 8+/40TcxztprqYoDFbO+aGaF+FSrBGB/xnJ440FQFK8YezG/BZFZj/gy/5eA8xEtDYw8K
	 3sYxi0qDbWgd5Gka8xX9aACD870h7otbMlOSO92XR3KuJyQBRMknulhCpfomkPTHduA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NEIMAqIa;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08E960A2633
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 16:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08E960A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NEIMAqIa
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so752559a12.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 08:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834329; x=1797439129; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
        b=NEIMAqIayhicW3YiPVbCXmdKOc0zkAJ+NnDDW1pduD5dR/Ti7p3mkEPDDQ2kjgFkYg
         2mBtqIA2Clc0w5c1w0W04suqqHs09QAFcUWmcQR+mQeSKWmNy+LH6rUfRBb8rMycpysW
         MZrvFBdNXApdzaPwnUl+ZzTibEB3OEjT42W4Y7N/Bv+laWWY+s2GT/8qQ/lNm8Zf6Gp4
         HbESvIkAAogjiwu2D0b9Pk/4VUNABqUJp8dICdojfxs7zxdWG3rouwwR0Q1E2noNXVNs
         qwUbv7tuGvhnBruR28C+in5P6cTiwIkqdSThhbBuiXDN9LI2cMTtfMRya4DOduMllg0G
         fQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834329; x=1797439129;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
        b=yG5UQoZVvw+Q+vbYdazHEZRX3KVjNobKwVZ16f2HDONkCGnGluKjFUFxuVVxL9kmDG
         jZ7FgGOaRzjxemwuTDMyBad7pg+FgtOew65qnv3aBpjBwC4+2GdBssp74JyE2+Y2gteS
         4PuTL5eduahUpf8Llxe9adw0a1teqoYMsrp0LGK0VZoZchTMZmCD90oRd55LsY8d3GvO
         OwqHJ5esf2+5MqJsHlD6mQtlpWbE7GQ9Z0ooP6sKHDTI2x660TjgaSH0mkRnCfxWHuTk
         v+xPp7kVWfx5O+Pbb/vmrAlLw6ks/+oZ8fC1+APoIMVpnODV3X5XhXUJWvNTs5xTRYcX
         QlrQ==
X-Forwarded-Encrypted: i=1; AL+hErHUmvXqrKq4BxuCPJt9iQuA4ekuLgpG7O3jwTQkEVhvHthpKy9poogsEQWtzk5OaF7uzeEsRb2jGuKDrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9TMHn2BpQUfxAWlESpsvz1EMIaplpL9aMp3OG8tjXGuDCvN7xZ
	frqf055A8JXoiEkN7G7LqgjOBtKFXhoVCMbFqjeXKTx5J4r4DikzO9vwNqfpFe93v0vlPPQXoIF
	QEZ67kBq42HFNnvR03UkeMg==
X-Received: from pgaa15-n1.prod.google.com ([2002:a05:6a02:648f:10b0:cde:7fbd:d614])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:468a:b0:3e2:8f64:e4ff with SMTP id adf61e73a8af0-41c5aff5d82mr3461573637.31.1796834328899;
 Wed, 09 Dec 2026 08:38:48 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:29 +0000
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
Message-ID: <20261209163830.476066-10-jthoughton@google.com>
Subject: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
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

uaccess_without_mm() is inlined into every user copy, including every
copy_{to,from}_user() call site on architectures that inline user copies
(such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
adds either a __bug_table entry or an inline slowpath call.

Keep the NULL current->mm check inline, but move the warning into a
single out-of-line, __cold function, uaccess_warn_without_mm().

The trade-off is that only the first offending access in the system
warns, rather than the first one from each call site. The stack trace
still identifies the caller, and the access is refused either way.

Compared to the base of this series (vmlinux total size):

                      inline WARN_ON_ONCE()    out-of-line warning
  x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
  arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
  riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
  ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
  arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
  s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
  loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)

This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
(-7 B) and ppc64 (-423 B).

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/uaccess.h | 8 +++++++-
 lib/usercopy.c          | 6 ++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 067f919e4732..bb8f5a111b3f 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -25,9 +25,15 @@
  * that keeps user addresses belonging to a specific mm must check
  * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
  */
+void __cold uaccess_warn_without_mm(void);
+
 static __always_inline bool uaccess_without_mm(void)
 {
-	return WARN_ON_ONCE(!current->mm);
+	if (likely(current->mm))
+		return false;
+	/* Warn out of line to keep inlined user copies small. */
+	uaccess_warn_without_mm();
+	return true;
 }
 
 /*
diff --git a/lib/usercopy.c b/lib/usercopy.c
index 9146c729c47a..3d547ecb74df 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
 EXPORT_SYMBOL(_copy_to_user);
 #endif
 
+void __cold uaccess_warn_without_mm(void)
+{
+	WARN_ON_ONCE(1);
+}
+EXPORT_SYMBOL(uaccess_warn_without_mm);
+
 /**
  * check_zeroed_user: check if a userspace buffer only contains zero bytes
  * @from: Source address, in userspace.
-- 
2.56.1.987.g2ec0ab4260-goog

