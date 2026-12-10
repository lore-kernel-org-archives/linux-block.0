Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914736;
	b=E14kV5uSVgnh+UjO1KtEqPG4mEKPPn5cQ+7VCi/6L4IL++N11aHCfIVsnekZfsmQBiul
	 yhQd3NRQgkWtEAES5qLrsKfnYEWSKqXNwtEup67WDwReKBIeSuSHcbwe3bypSlKJ4vX5o
	 Bs391dihWX9I17/sVUr4dVkL5vVDbvblcR0ShkH6wJGgOreeZdsvCrahx4of+91NcdlSc
	 la13hBzqm0OhdYBVshdpF7tufABkFWUI9JcnSke4hjC+CbII7cFPxHSIephmCDPp9gGvV
	 G2FPz9z3zfCQ5K+ghweJUKeVVDXguAT02EtwTxaIV4r9B3u+cZ3L2YKZODOny23eEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914736;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVhnztOKScQewwLT2SHRBWYHwXEbYace+2hg7iIGdjQ=;
	b=UxRuTtpBSPN1SDTe7GoXVatfoZynVDl+4lV+7xpqQdyHMV8FERb7ne7s52AsLQ7LZQaO
	 ss+n8+GNn0Pn80CRbpWhc8g5yCEhymoeEQPnKOYtealgt5KT8NyiHv3etYo35QoimKl8m
	 f0boBJ93puiyQbbOsMQ3DstaxagDwsgNr0tA189Uz6wwXP+341AduJD+7bOxZWalK41vW
	 4biEThIjfzq5XhyvdZyU5The3plqdeMnhoYfTn8aXS/eRTW8CldwbUKrbs7teluZuTPfR
	 epnWDdgzKtiS7hFXATGs8rJ2nnMJP1JHX/+SYLY2o7lqM00r2tftNUhIylQHwwRa4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AAF606A691
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 14:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AAF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552751333so346851466b.3
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 06:58:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914734; x=1797519534;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KVhnztOKScQewwLT2SHRBWYHwXEbYace+2hg7iIGdjQ=;
        b=j2SDYAMrlSXGsgH9pUZXji4DdgUimI7qdnmiNY+hBOBEKgwdKjcEIKOZLOXasyP3pf
         sERcvXOvGhVkLldIHgZURbLEr7VtO2dcKHyRaTIm96MTEDxAsbGUGHf0tYRTKLYFwIRR
         68IiVceKxMbNWoq/uUksmnONsXOgg5hjtpSYF8BcNWDN/scl13npjXBB0peTMgKcJBzp
         ScuewGu1boS4mIl8xuTBqyRpO7nii3Xzzy/0L+Ck/67gkKlCiWzXu8N8dHuelga9i13H
         lRT+tb52vvRbMI5AVqS+ZQTlPzsBi4bgwjGsL3EtJal+QS97q121EkQp26mZwZh42f7L
         RT5w==
X-Gm-Message-State: AB4q+uHfcH4tItIxmtAh/9ozafejKgLf9WieTHbAYog4PmXkfllvOIH/
	7M+Uk4Z3iszLdR/Nho/lYnfwoeRNfIMlvPgb6XI2YVt6YZiosX2pRMXRIXuQLg==
X-Gm-Gg: AZFdTZcykQOh0rEtwDJ4Qj4cQA1T6GNylVXnd7jPz0DQ5kjtx/aszMEM9wBPWWCcu4v
	sVmqxm52ayYPDrj/SB9F5RULj602QI+K2fyKwbjx2WgL+mEcqLhsN2kp/hjuEopPVdoOZqs5rEG
	xlKaGVnCwlPKoJDfjuBsDgTO63xIMomKCbgHr9uqXng5iLKsjOlQ1lnC0TL/32tMKLvCjeMh+kv
	oXPh9W89p0gBX/af8IIx50U34I/pzTVFZ/VhxRw+U/bkdAlC9kOEbnbbbpXsM3vt/RhDR48JaJ1
	M1Ouq2Ye8Hl/w+Ni1kaP81NYcRB/AYZVhOCnGSzth2wWAqeNPVj4qNFOaVS8NXJgExX2l8LOdBC
	muZPS0TXW5X1joF3/IBmJX8pmEKJNhsxlYEUsEmjsHpWgPdi2N5rzT744ZHQ/ftyJD3GyfxJ6KU
	qLGQbYb5vIbqDZEAdbXeechtjo2we4kFr9oa28mRIdRzzHu5zq7lv8EFFOinY4XXTBhQojjDZFs
	6N2Xj0Hx+ka25b77AACdsEw+DtxJgE0k6dyewMzgbFZehxzjhcSYURPIVQcqwEMfwNjcE2M9/2D
	YRVS/4dQkbNI8oPICZe8tcgekAvzHIOjgVSiWUp1VE95KU/vGQ==
X-Received: by 2002:a17:906:7952:b0:c31:8cfe:9a25 with SMTP id a640c23a62f3a-c559644baf0mr491207766b.9.1796914733577;
        Thu, 10 Dec 2026 06:58:53 -0800 (PST)
Received: from [10.68.32.41] ([5.194.175.168])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm203568166b.34.2026.12.10.06.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:58:52 -0800 (PST)
Message-ID: <304fa102-1818-4cce-a10e-87a9c385d943@linux.com>
Date: Thu, 10 Dec 2026 18:58:50 +0400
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
Reply-To: efremov@linux.com
Content-Language: en-US, ru-RU
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
From: "Denis Efremov (Oracle)" <efremov@linux.com>
Subject: [GIT PULL] Floppy updates for 7.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jens,

Floppy updates for the 7.5 merge window, based on your for-7.5/block branch.

Please pull

The following changes since commit aa7014f8d7565cfea117eac36a5de0a05eba65a4:

  cdrom: fix brackets (2026-11-09 14:41:45 -0700)

are available in the Git repository at:

  https://github.com/evdenis/linux-floppy.git tags/floppy-for-7.5

for you to fetch changes up to d4f804348d99f6b79066f593a67d585ac0fc4fd2:

  floppy: fix copy_buffer() OOB access due to ignored clamped size (2026-11-24 00:19:49 +0400)

----------------------------------------------------------------
Floppy updates for 7.5

Fixes for long-standing floppy bugs, a clang build fix and two
cleanups:

- Select the FDC before arming the timeout work, from Cen Zhang.
  With a short user-configured timeout, floppy_shutdown() could act on
  the previous controller's state or race the update of its reset flag.

- Copy only the clamped size in copy_buffer(), from Kanishka De Silva.
  Since 5.18 the memcpy_{to,from}_bvec() helpers copied the whole bvec,
  which could run past the end of the track buffer when a transfer was
  clipped.

- Avoid unsequenced accesses to jiffies in show_floppy(), from Nathan
  Chancellor. Recent clang warns about them with -Wunsequenced, which
  breaks CONFIG_WERROR=y builds.

- Fail the open when floppy_revalidate() fails. An interrupted
  lock_fdc() or a failed page allocation let the open succeed without
  the disk check.

- Take floppy_lock when floppy_queue_rq() reschedules the timeout.
  It has called __reschedule_timeout() without the lock since the
  blk-mq conversion.

- Fix the message of floppy_set_flags(), which printed the wrong flag
  value and said "Setting" when it cleared the flag.

- Remove usage_count and is_alive(). The counter has been 1 whenever a
  disk exists since 2.6.18, so its checks never fire. is_alive()
  reported "timeout handler died" during normal FDC handovers and could
  not detect a real hang.

Tested in QEMU with a floppy test suite (fdutils/mtools/dosfstools
workflows, compat ioctls from 32-bit userspace, concurrent I/O and
media changes) on KASAN and KCSAN kernels, and with Bochs' FDC model,
with no new warnings.

Signed-off-by: Denis Efremov (Oracle) <efremov@linux.com>

----------------------------------------------------------------
Cen Zhang (1):
      floppy: select FDC before arming timeout work

Denis Efremov (Oracle) (5):
      floppy: fail the open when floppy_revalidate() fails
      floppy: take floppy_lock when rescheduling the timeout in queue_rq
      floppy: remove usage_count
      floppy: remove is_alive()
      floppy: fix the message printed by floppy_set_flags()

Kanishka De Silva (1):
      floppy: fix copy_buffer() OOB access due to ignored clamped size

Nathan Chancellor (1):
      floppy: Avoid unsequenced accesses to jiffies in show_floppy()

 drivers/block/floppy.c | 68 +++++++++++++-------------------------------------
 1 file changed, 17 insertions(+), 51 deletions(-)
