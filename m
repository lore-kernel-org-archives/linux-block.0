Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834317;
	b=JWhKcGy44kwuvsgQfkz7TVca28gTtNCV5TvqO3O9M0lTBrVr1svE5Mq4vq921qyNUzi7
	 2+uAqCDaZCw3iCodr4E5Tsx3HMf1HYifSJ9Szz1E0Sa53q88aSQeDB1UPM/cyKI/fTQHY
	 9sQCMblh5eNL9KppDuBeltiHmEXUT8mBsYDxBQxXgMxybPRrRwB9qAqjVmOpIJXUWfN2a
	 9DxXTJVrSP49txWbfB0Oi8OvG+lj67oBCbs/RH77gfDl2e1JbYPxP8nJrnKXJb9PEGMgu
	 qukXNB5ZPbFFGVtsfqDqPxKQoOkWTRNoNH099aVpHcDv7CXaIm36aYuLr/11HGG1hHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=jSUZhw04zwI2dycWdD27BIvfWBLiPOD+I4ue8gEgWTOo8+nkNLDw1Jr8O7o2rz6bAqDg
	 dygzM8VUUeWSy4Q54pq2GXOT+v+hEqe4gB+XxqRXRZdh3cT1XxjjwZIR0IFuXaSTX3vsw
	 dGYxLR5flnTMKytvgaktc0COGmXOLYRqJy3JlGLA0AZohLw9uPLNJkUwvCfXDR1M3or/h
	 QEYAbSYdzhey0Kqqx1wu0khtJVZ2ahA/xPNbtcpZlNGK7Fa+urVZcW7DRJcCbOFL4Dudh
	 R69IJ2WE30KKkR5TJlhjl7v3NCUyCsM+oppFaB42rpgt4Hwi1+ahSAkUkpBkltFD/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQ60PeSB;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318B9606A6B8
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318B9606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQ60PeSB
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f045e399acso12424205ad.2
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834316; x=1797439116; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=AQ60PeSBBJ6/CvURdnV1aAJUu0avJkz+WAZjGmwrvt1Pbk+jCFcURnVKc+dRvhy4jV
         iEPhwMCkMKA2/sxpB9LWY/kBNZ3zPWi0rBjhJJPUeFoWk/xI0EnOhO12zFC4V3SLJFiC
         lLxieX2FYsnub2MxanQFyAwYZdL8yALl9WncnYvHFiFXlSeJBK0Zpxzcc9p8JvLqUsFF
         3PGcCaZLV+1QPH/v7hEbSj04MieLN6oLWlWcSC4q/ce3H9KTjwRIVag7guGSSa0jbI5f
         IpR7rY9n9LsJpTkDaUIPOzkDt4XzXSrpXcshQyCfSsst2FV2iVomnCWnVhLP9oMyi9qV
         gPCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834316; x=1797439116;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=IpTIc1s/fn9gHs85vaPfxe46fwAUmEDZR2yq41RIVjNdzfxd2eGOG1dI8cXT2B5iaz
         2qtcvCwFE0jCPPzs5VPuq+Glh+liBIocXZ1aPqw9EoMJQ501zYanus/MPdPPCUeKcEjs
         7GgsF5YzyRuqaECf8OZImLbCH6po0+WS8e8axoFxwEdvmXTHU7PZ+8vE/mV0C28FX7y2
         52x2w6NC3V/In2Aqho00RtS0cANKgLG/WbXQx1CuTyOMOItVBiqI6yX6FOKQseHKG76n
         gAvORR8CpT1cF3M4aEclF6N26ku9tbGDsYOfpt6CFZ7AcuRXAhMuIjtWKQBGHnjt/kwQ
         Yy6Q==
X-Forwarded-Encrypted: i=1; AL+hErHea+d/lxta9ZiCI8GYOG4UfruCYirnuE5+K7zqCVd3OxIcQj119BY4fVPQXeXWGcSAw1aDfo3KZ0hJ7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKTHR0533OHKZJW3kWK4j9V4oXos3pjnrwlCcS5iIwznuhYeF2
	Y+9nviA6DHrbyIF7nSAikUzDiSU8s/sBZca3QbGjAJ8TtXjOheICPwte0b98lSdZeFLkM8uV/K/
	mTfZotBVXjX6SCVbuheEcmA==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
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
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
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

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Cc: stable@vger.kernel.org
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

