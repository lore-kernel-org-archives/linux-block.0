Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781363;
	b=bbPqdfv3YsdCeJmwqrKsCRnI8MYwJwpuyp2iQcmQ+cw83PhpA86Hq9ZGruc1guHpMmQk
	 B8PwWoN3SGKYTKpikQYJX+GYoPGkZhQbTXHdyomCZ1Dk7IiV0sA3ePMqPFAFtbwUkJ2VR
	 qUKXati4K8XlHfZfnjq92qLD9mgdn1XFcKKzDFrAZHiNIHTeV+zH9iR5ZWAOtctTVZ/E3
	 ZyhjDW9nJaTXdnZsvT18FJDWzOj5S0+5MP8MlX8SlMRtgvHlpIFCzLW/dF/3VxAdwpMs4
	 uAjXtTDf8y1OI/zGclh4XdGGCOrkXzcJXCHAerhXjq73SCfTdqxAwMcwmz1p+mMOoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781363;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=IeILUPlwAGO3Kp8CNHNMNXF9jN+NFvD9LdPUjatdPdM=;
	b=BNmKw7N4HInYCLIChj1YBdi6MDW9qhKuhNrZk9wRd+hNPNdmEgCxOWD0vtrsasGKGnux
	 fJxjln2uAJbzQaqfN0ifaMwltli7x3i7HqiBiJDAPkjroY/HB06LxQddu+f6W7zPtWTub
	 znx5D3u+4a31OZQ+LV1BVx/J/fcs2/ThDviS8KraT8e6ghKDaSPyvttJmcOAsya9/SgOD
	 /0SUXKC/pr3WYhW/fGR2d4c2y8teeSDobgyAKDk6PRXrTNiDdzJrwlqXtknDZVb3xsjrK
	 MZbZkSR2FJobbtNeK6J4LwS4uSs1iVQHJZFtZffUAi/O5zTc0JvjWxlZamAC44LJvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Sbv7OIg/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ooy+HAlz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LoDKZE4U;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HoDgkzSM;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF751606A31D;
	Wed,  9 Dec 2026 01:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF751606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Sbv7OIg/;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ooy+HAlz;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LoDKZE4U;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HoDgkzSM
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E2F262277F;
	Wed,  9 Dec 2026 01:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796781361; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IeILUPlwAGO3Kp8CNHNMNXF9jN+NFvD9LdPUjatdPdM=;
	b=Sbv7OIg/MIGtu1cELv2M2KKn7JpanuZEC80jcbOb4yh3mTdiHNXPkk0bSdKXZoXvvx1sQV
	Hes6ePDxw0lyKiOSDu/phBq7baEDANwWgGk9+C16fM+UBtdxQ24Y/h4q1D8xJJBOhX+ARo
	4K6SSVw1S/P5c54TT/gyvS7XZAtWN8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796781361;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IeILUPlwAGO3Kp8CNHNMNXF9jN+NFvD9LdPUjatdPdM=;
	b=ooy+HAlzxhAW2WjcjldZAz2ZQ9UQxDiTD5mFwh2bH77P2SGHAM9Skp+bXi3xxscaXDKG6r
	zrLoILL9zseP0MAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796781359; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IeILUPlwAGO3Kp8CNHNMNXF9jN+NFvD9LdPUjatdPdM=;
	b=LoDKZE4U7DouFgpXQUlUNzvqgxr0ZerK7Tu2CqdQbUyCDIoLWSDA1/Ju3nKmSyBWUgOiUd
	SkqLjR69VjQDEcmjToQTzTvH+VRmakNynDHOiW1/0993U6dqHRaJ1+b2gwI4rEWZNcmy6y
	IsT93jHLPeXepLEnG1pQAZAG3lhqMac=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796781359;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IeILUPlwAGO3Kp8CNHNMNXF9jN+NFvD9LdPUjatdPdM=;
	b=HoDgkzSMPy5srNKcX420ilfSqlH55qeOE2mXI64vRCHQfsqAptYyxsk0Bylen7mYMwN/8i
	S7KA8D5l/Icuw/AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 47F39134AB;
	Wed,  9 Dec 2026 01:55:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7JjkJS61GGvqEgAAD6G6ig
	(envelope-from <bdas@suse.de>); Wed, 09 Dec 2026 01:55:59 +0000
Date: Wed, 9 Dec 2026 07:25:56 +0530
From: Brahmajit Das <bdas@suse.de>
To: axboe@kernel.dk
Cc: ming.lei@redhat.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
Subject: Re: [PATCH] block: release freeze lockdep maps before the freeze
 state can change
Message-ID: <axi060Nq3uSALmE1@suse.de>
References: <6b09fccc.15291bde.1a1328.0230.GAE@google.com>
 <20261209011211.670741-1-listout@listout.xyz>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209011211.670741-1-listout@listout.xyz>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	TO_DN_NONE(0.00)[];
	TAGGED_RCPT(0.00)[0c1cc7a4dd90af186bc8];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -11.80

On Wed, Dec 09, 2026 at 06:42:11 +0530, Brahmajit Das wrote:
> From: Brahmajit Das <bdas@suse.de>
> 
...
> ---
> This patch was prepared with AI assistance (Claude).
> 
> Testing: syzbot's reproducer did not trigger the warning locally in
> ~47 minutes, because its device names leak after the first iterations,
> so I used a small C program that races DM_TABLE_LOAD (empty multipath
> table) against DM_DEV_REMOVE in a loop. To make the window reliably
> hittable, both test kernels add msleep(20) for dm queues on the owner
> unfreeze path: between the unfreeze and the lockdep release before this
> patch, and after mutex_unlock() with it. With syzbot's config:
> 
>  - unpatched (822ba3a89c78 + delay): "lock held when returning to user
>    space" within seconds; a debug check showed queue_dying changing
>    0->1 under the release, with the remover thread as the new freeze
>    owner, 287 times
>  - patched (+ same delay): ~16000 iterations over ~10 minutes, the race
>    path was hit at least 2313 times, no lockdep warnings, debug_locks
>    still 1
> 
> The del_gendisk() hunk is build-tested only; this reproducer doesn't
> exercise a disk that doesn't own its queue.
> ---
...

Pleas feel free to delete the "This patch was prepared by Claude" line
since I assume it's not required to declare it any more.

-- 
Brahmajit Das
SUSE L3
