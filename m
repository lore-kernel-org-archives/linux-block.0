Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757397;
	b=x6cxLe9zdncq9Eu42jM+3AfGyqq0rzEDqrH7RFwWjkXofbO4GqNqIZvgNM0FnKe0Q6K0
	 nuHNgkfWLjaaeoxuOxa+nJBnCP/Kb0AILElHscnBzO+f78CNnLimQvsf+VnXpcjGlneoT
	 PPGd7yVEK1u29M80YGF/l2GgMcAh+/VyUetKbWOL6Slx5SubCkyXG6Mar+LLBEKhK9Uvo
	 N5at+Qpp2PsLXJtFkMtq1/hAZIN1iDdNMWAnePliX6Fs4WH0Xr9oopnJkwXkCaZPAF8UZ
	 tp5r0q9fFgby/4MYC5eQ34aVnp8srgq6FI7CgKoW927cD2gDao/mGlVgqKJYbfPkWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NFA6OXp+8wP/KatNUfAmdENwc9GuFRWufGB2mFIRpDI=;
	b=fNhxgICCH3gUjoBft52CR7mkqIcIX5AbZrXN/ffhAGqoMdnb2QRmL20YJiYAYMstevw7
	 jFiA0cDlL/enuUp/YwEIvIO9DUYQT2YKcpZTqr4YsBz4ZULQZnJhH+ZEgZBXsKxYae/Tu
	 2W7T+korlBtjwYbtt4v5CRuM4a38RIsMi4chbTwjJw8ucYRh7aa2snbw8RTHrvh8B2lRw
	 9ZDzaBWNAPVlW/pKmQ6C8ef+rHXgh49QqErmycBRhP9LXk6o9HxbXbA0r4ZkegvWvBcgy
	 Z4jJ/JijLfTEaM14oXrwR8de2pJBW43mRyVyP437KveoOadrw5Nlalt5AMe8MbLbirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAVpC9M4;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D784606A683
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D784606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAVpC9M4
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso32646815e9.3
        for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 14:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757396; x=1799362196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NFA6OXp+8wP/KatNUfAmdENwc9GuFRWufGB2mFIRpDI=;
        b=DAVpC9M4n8Z6ddOuCclP7R3/79a2RibqQwE3cAZiezje7HiUURSX1z/X0/Ctvfj+tw
         EzYXohx15J+NFHnnNR6pyaepP9H88QWjCbsoyuXMkONyWJT4rnkpQi827nZ9ZKHAi24J
         qefluPc2YMX9ZCBTcvIzbho1bvQQMVnYEp/S8bwk9T8FmmkO8hHhmK+eiGuzptEY78SJ
         jDZ9j6g8C4mFrR/MWkQ19+r4sXcS1LtnnrU4EK+eE6sTQCGp1jZWoJ2W47rp2M6MtwDy
         2yAKxus1QnWCwYa9i8hadxDpSLKCyfGCMzr9dLduq4xXxjNLHR1DgSG1LCI+M+//SYDu
         joCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757396; x=1799362196;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFA6OXp+8wP/KatNUfAmdENwc9GuFRWufGB2mFIRpDI=;
        b=zk5Yhf9k/QP4QpB4EwKcee9JASgtnMFlgr+yGQwephVpo0tK0cwtBNNJ3eNdQQId79
         1V/Mvrs+GikWF1f3N9mZ/mKA18wmyGFnr0NppfzYwuZMs0y6qczPTqxrlNt/96CDCB2V
         pZoMBnyG588OfZie8QiQ3/DcAK7VQcJoDeRYcZap/YNY0+S5HvrFpBw9t5vkbuXdOixT
         1uP8wQT4h+fLn1D+ARPD2qwzPLbKatYFkB75pl7DlVn7d8wIevLiM1D1EuIr7RrMmdYV
         Z9fjU8szIn/3Dww4Gfw+lYKjQ3sIZuHIOAy1QNYkFbgj77BMGvENjUbSIMs1It/lskqa
         jvjQ==
X-Forwarded-Encrypted: i=1; AL+hErE1wmcGccwfTpBW3WmpIYuvY8xUnNJytEH4GvCQ5nSpY87SRzO6l0qga7os4u+IdL08oH7HHcMH+41aJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHW9Lcn3o+OtFoFt5G0FZK3lIY5EvEasOakUFjBJ03tyebLKiAs
	sttlNKR+/DlpJyn6zd0TD+UvRRqadaW+z/2yWJ9LrJ73N9elTI5yUb7p
X-Gm-Gg: AZFdTZeU3O59M1niFQck8g7Hc8/7oF0tBRu77ToQ2y3bni6JSou6d9V6XYrLOdYUaME
	qu+H/EaRe2DovrvLYX6dHVy22j/RHYQPDyVEsuj5Pm2yQacozT4xC2nXVQg6BfTSUffJ4WJzz4h
	GHOvuSNSJQBtsOKPtFRj7wjNalQTAjehvwThMs/JxVSuo99m5jNIJzEOi+8F1sY991dNuXkh5qn
	PMLqnCDIMrKdkN99A8WiWHLWE2Jbbgp1SpEAT7r683I1uYD0vk9HPHCrMcd8b33nrSpsNMYZu3+
	+opytg85MS4XzWuiD/v4lPmaOT5p+i32cTl8ALrMSIsw4LR4ML6q9wbtj4SPDrhbnHuVrfYaryv
	kY+SLh+qro7OVceu++clvIXVpYt4fvkjeP+q34qzmfYTPtCrAa55OulzoxmisDU7MbgNB2M00SK
	8CuS2ghT8fRXf5/Ctdd7mPI4jpGk5PdEUCChhYamw880dsHBwxyCuq8bEOr5tFVoEgsJs7J1Cdl
	w7Dmeh+P5BhDqPBfWXmL/cXx/Y1XC4vOqdVjzEW0p+NR6H+1KQrgZFtkvZZYmdupFkNLz+KYAXS
	kw2/ZyMVX6y6YM4y5Gw2vNseMDUpIqzG9UdKfOBENuFk50pHk7VWg4nQpg==
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr422016345e9.30.1798757395536;
        Thu, 31 Dec 2026 14:49:55 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:1e3b:27be:62ed:3fed])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm629475055e9.2.2026.12.31.14.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:49:55 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+c623550646f9be657bbb@syzkaller.appspotmail.com
Subject: Re: [PATCH] block: keep bio slab caches after their last bio_set exits
Date: Thu, 31 Dec 2026 23:47:47 +0100
Message-ID: <20261231224931.23482-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
References: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Qiliang,

besides the speed-up, this patch also fixes a lockdep report from syzbot:

  possible deadlock in mpol_rebind_mm
  https://syzkaller.appspot.com/bug?extid=c623550646f9be657bbb

bio_put_slab() calls kmem_cache_destroy(), which takes cpu_hotplug_lock,
with bio_slab_lock held. blk_crypto_fallback_init() takes bio_slab_lock
below the ext4 and fscrypt locks, and cpuset closes the cycle:

  cpuset_mutex -> mmap_lock -> vm_lock -> mapping.invalidate_lock ->
  s_writepages_rwsem -> mk_sem -> tfms_init_lock -> bio_slab_lock ->
  cpu_hotplug_lock -> cpuset_mutex

I tested on f69035c81d74 with syzbot's config (built with gcc) in QEMU:

  without the patch: splat in 3 of 3 runs
  with the patch:    no splat in 3 of 3 runs

In /proc/lockdep, the bio_slab_lock -> cpu_hotplug_lock dependency is gone
with the patch, while the other eight are still recorded.

syzbot's C reproducer did not trigger the report in my VM as is. I had to
add an fsync() before the posix_fadvise() and madvise(MADV_RANDOM) before
the read from the mapping. Without readahead, the fault takes
invalidate_lock while still holding the VMA lock.

One path is left: create_bio_slab() still calls kmem_cache_destroy() under
bio_slab_lock when xa_store() fails. That needs an allocation failure, and
I only found it by reading the code.

If you send a v2, it may be worth mentioning the deadlock and adding:

Reported-by: syzbot+c623550646f9be657bbb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c623550646f9be657bbb

Tested-by: Björn Bärtschi <linuxsatellite@gmail.com>

I used an AI assistant (Claude) for the analysis and the test setup.

Thanks,
Björn
