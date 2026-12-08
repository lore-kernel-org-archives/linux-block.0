Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741401;
	b=VBzUixgZbJ7vKgaaPpNGcFw1dMTWgzrJYls+Ij9aSqcrmRuF1PhWLXlojuEuNPS4siL/
	 jSAu5IhaMCTRIOjm1vJP37DV5fUQ0rUTpvdkusZVzpam94VkNm6YyRNbrxVjB7pCL5sTK
	 Aq2aPlgyzq/Mg3AUizgl1W3O2cFsbklgoKD4hkzSj78gcxizzQ7z1goTpAQHtRlXPs5EL
	 +jn93w7mZM9o28kErkpZYjC7geQOoemohvqEQfOhiOmuSNJU0lDBDfAmKROF+fdpwgbEs
	 5YLiVUh1cOmQCIhWYJJgcIculcLbdTt+XK6C13DnC4MhYcmUuemLtrfwBpPYT0Sg6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741401;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=8KBK9KGOUL1z3yrA9xcJUWhEyhDCkYrjiaE5w2t5ou0=;
	b=0hcVqD92uMEMGYiE+tyxc5/lulVSyg2O2H2X3GQz377l3m56AVjZLspNDNaa/OcQHvYw
	 aEtCkjYp8HRWmXy12CAc3JdeuavYPQp8CmRnP0qCJgpzYnBIo9teppK2q4pld17rObzcm
	 ogWKFlG3TOJHOoxe8vmLIeC/b3UumgAjuImM1oeGWBZbCcTYaJt+bCUxbhPRCXA14j0bF
	 ujY0TXGci7W0LQ7Ykp83W/HumaagR45//hQXqjAMoXupBVYViXwDC1jWvwXvqk89bE2y9
	 VxmH27h3YbrqAYNwPtHnMWoNP2ADa7tL0jSe0gVxjldBdPxnhV5TiNbhz+3Xcrjum+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9945606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 14:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9945606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c467e19391so6208487b6e.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 06:50:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741400; x=1797346200;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8KBK9KGOUL1z3yrA9xcJUWhEyhDCkYrjiaE5w2t5ou0=;
        b=RLeVUML+Y93qku65OmQ67ZcsGe5AFAPn5lF3yuLtDFO7Y+LJgC+ICHvkuCEr65W5iU
         QqpJgE2SXRGATL9LOeqngolApES3uoMv71Q0Zct+DrFpBjMsYG77cBoZzwSntjGEds1e
         icTxv8FEIn6rdIE1MLsdv6dI1IjISfGiHhnuFt2wGZbkNEWAGMMS4SKqQwIyVTbCqLl9
         FNQrO2WtjprrfiVgwdwqOoP713yQut1QB1P++rrefes94dxHuuOfcQmXxxV5NuwiXWLR
         ijoqaRt37MslwzKbxZFE7lVwjn9eHNlmy2Jh6e0za3RXOLhP+7e+g+zQigyXOnEdqFWS
         NdSQ==
X-Forwarded-Encrypted: i=1; AL+hErHowk8wDgWuTvftUQhND1vOj5OEB60YvE5ht4xW2wNZrIB7C1UqHKKSwnLN/LgR1tpkDi+81F16VoctMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcM9UiEFb2LSKa3LQLTseCWqgXwm/8GEKHvJLEFe6Z/8Mtdikm
	FIMHuwRS0KlB//2ZgDx7ZCCjAI+0JqxOQprGzQbmnmYYmIv1/cNN9V5kTRMKVjfgVPi17DqkMNS
	4jZIv555sOQSiOjmBkK99hoZwxsB85Z5Wjf1ehCYQe5dcK+UR7CgVXwq8hNs=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1921:b0:523:dee6:7ae0 with SMTP id
 5614622812f47-57f208a4ce1mr14223258b6e.58.1796741399915; Tue, 08 Dec 2026
 06:49:59 -0800 (PST)
Date: Tue, 08 Dec 2026 06:49:59 -0800
In-Reply-To: <20261208144944.4015775-1-listout@listout.xyz>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b181917.f374d554.853e3.0013.GAE@google.com>
Subject: Re: [PATCH] DEBUG: blk-mq: check freeze lockdep snapshot at unfreeze
From: syzbot <syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com>
To: listout@listout.xyz
Cc: bdas@suse.de, linux-block@vger.kernel.org, listout@listout.xyz, 
	syzkaller-bugs@googlegroups.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> From: Brahmajit Das <bdas@suse.de>
>
> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 822ba3a89c78

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> Not for merging. Debug patch for syzbot 0c1cc7a4dd90af186bc8.
>
> Check whether q->mq_freeze_queue_dying / q->mq_freeze_disk_dead change
> between the last owner unfreeze (under mq_freeze_lock) and the lockless
> read in blk_unfreeze_release_lock(), e.g. because a concurrent
> blk_mark_disk_dead() started a new freeze at depth 0 and overwrote the
> snapshot.
>
> Prepared with AI assistance (Claude). Build-tested only (block/blk-mq.o,
> x86_64 defconfig + PROVE_LOCKING); not run.
> ---
>  block/blk-mq.c | 41 ++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 40 insertions(+), 1 deletion(-)
>
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 54ccfc43c27c..01a7704ac328 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -208,6 +208,32 @@ void blk_mq_freeze_queue_nomemsave(struct request_queue *q)
>  }
>  EXPORT_SYMBOL_GPL(blk_mq_freeze_queue_nomemsave);
>  
> +/* DEBUG syzbot 0c1cc7a4dd90af186bc8: snapshot as seen under mq_freeze_lock */
> +static bool __blk_mq_unfreeze_queue_dbg(struct request_queue *q,
> +					bool force_atomic, bool *disk_dead,
> +					bool *queue_dying)
> +{
> +	bool unfreeze;
> +
> +	mutex_lock(&q->mq_freeze_lock);
> +	if (force_atomic)
> +		q->q_usage_counter.data->force_atomic = true;
> +	q->mq_freeze_depth--;
> +	WARN_ON_ONCE(q->mq_freeze_depth < 0);
> +	if (!q->mq_freeze_depth) {
> +		percpu_ref_resurrect(&q->q_usage_counter);
> +		wake_up_all(&q->mq_freeze_wq);
> +	}
> +	unfreeze = blk_unfreeze_check_owner(q);
> +#ifdef CONFIG_LOCKDEP
> +	*disk_dead = q->mq_freeze_disk_dead;
> +	*queue_dying = q->mq_freeze_queue_dying;
> +#endif
> +	mutex_unlock(&q->mq_freeze_lock);
> +
> +	return unfreeze;
> +}
> +
>  bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
>  {
>  	bool unfreeze;
> @@ -229,8 +255,21 @@ bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
>  
>  void blk_mq_unfreeze_queue_nomemrestore(struct request_queue *q)
>  {
> -	if (__blk_mq_unfreeze_queue(q, false))
> +	bool disk_dead = false, queue_dying = false;
> +
> +	if (__blk_mq_unfreeze_queue_dbg(q, false, &disk_dead, &queue_dying)) {
> +#ifdef CONFIG_LOCKDEP
> +		WARN(disk_dead != q->mq_freeze_disk_dead ||
> +		     queue_dying != q->mq_freeze_queue_dying,
> +		     "freeze snapshot changed before lockdep release: disk_dead %d->%d queue_dying %d->%d owner %s/%d depth %d\n",
> +		     disk_dead, q->mq_freeze_disk_dead,
> +		     queue_dying, q->mq_freeze_queue_dying,
> +		     q->mq_freeze_owner ? q->mq_freeze_owner->comm : "(none)",
> +		     q->mq_freeze_owner ? task_pid_nr(q->mq_freeze_owner) : -1,
> +		     q->mq_freeze_depth);
> +#endif
>  		blk_unfreeze_release_lock(q);
> +	}
>  }
>  EXPORT_SYMBOL_GPL(blk_mq_unfreeze_queue_nomemrestore);
>  
> -- 
> 2.56.1
>
