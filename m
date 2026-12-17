Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492568;
	b=XTO3NJqz0v1il3HdVIPOPw+SvJ3Wnu1A0otEIjqkrknWbWZDybsKEEo8v3m0sGm4JhA4
	 KKJHQO/NSjrdlRMWBo2Lv2lrxAoo1lQijQk317nUh99p0AQA6TyamntDICHlaGua3je3Z
	 YbiEdBw8I+W/Nf2eI4dzuEZm6t/5+DR3wKENG7skMsePTJb6yhAfbhvLuMNIjuKyUW/S7
	 z0GwSJ7s4OVdLwEy6KAWls/BzyZB8vdFpNSgy1Yx7BnT7Jfn6kIfFhOkjTWYRklpanmNv
	 w7ChX6P9VtKipy5McqGP+q2RKRWK/W0AKdCXpc/Z0gWgQENmyEAs8yn9F8BBXIkSpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492568;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=BtT4okyy8u8sGdZq3SHCCMI3lsdBN868j57Nb3K9eiqPy5C/j37LSyIbbEWeUM0Sp8nQ
	 5afKlzKf0kUkTqBSpj4k+3asHuQBZn9vwfplJRX98PQyhixB+GBhsQpSXqosLisJHBN6z
	 CYhIlaflZr9zDOSy+RXBBoZHsyMyGq3Z+d/iwGDU476GscxOpOv718x/SR+r9vF0UJYyf
	 OvMJuF57kldCTWCNL11WUtbRSReqsDcLDdYPqzpujGSrzl+yeij/J32FRDC3B45U6G2JD
	 nsesRF32BAhyYmji08eQmHY2v2egRc4YwyXtMYgWc9xCO8YnCiPVbWcExzee58Uv9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xr2KXnAS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400B4606A31D;
	Thu, 17 Dec 2026 07:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xr2KXnAS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 63A4B1F44F;
	Thu, 17 Dec 2026 07:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797492566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=xX3ZavOR73br7tLgtEDw70xuLVn+/vfqE28PktEOUCzxpLoUHi/wGx4B9e3sOkY4GLIFWr
	TQSV6jrlQftc144B33foecOJk5ewYvTnGA+eSPGKQHPqwqW/R7IT6htE7ml8wot+0biK/R
	cmwfH2yGdJLuNELfZ3cfQ3JFLTOEobk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797492566;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=Xr2KXnASJHtGDsmZgbtldv8u9hgAIzJpJPh/q2KizmsIuDGPLsS00NC+9a2cIQckuSEIce
	5B7lJXOnCz6ewvAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797492566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=xX3ZavOR73br7tLgtEDw70xuLVn+/vfqE28PktEOUCzxpLoUHi/wGx4B9e3sOkY4GLIFWr
	TQSV6jrlQftc144B33foecOJk5ewYvTnGA+eSPGKQHPqwqW/R7IT6htE7ml8wot+0biK/R
	cmwfH2yGdJLuNELfZ3cfQ3JFLTOEobk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797492566;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=Xr2KXnASJHtGDsmZgbtldv8u9hgAIzJpJPh/q2KizmsIuDGPLsS00NC+9a2cIQckuSEIce
	5B7lJXOnCz6ewvAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EA0A41348F;
	Thu, 17 Dec 2026 07:29:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id R/KfIVWPI2v0XgAAD6G6ig
	(envelope-from <bdas@suse.de>); Thu, 17 Dec 2026 07:29:25 +0000
Date: Thu, 17 Dec 2026 12:59:19 +0530
From: Brahmajit Das <bdas@suse.de>
To: Josef Bacik <josef@bacik.io>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com, Jens Axboe <axboe@kernel.dk>, akpm@linux-foundation.org, 
	david@kernel.org, edumazet@google.com, jannh@google.com, kartikey406@gmail.com, 
	liam@infradead.org, pfalcato@suse.de, shakeel.butt@linux.dev, surenb@google.com, 
	vbabka@kernel.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nbd@other.debian.org, syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
Message-ID: <ayOPAJ39rhKzLKoj@suse.de>
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin>
 <1797350932.b611530326074063@bacik.io>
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
In-Reply-To: <1797350932.b611530326074063@bacik.io>
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[31ecad7f62245b251cc1];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[19];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,syzkaller.appspotmail.com,kernel.dk,linux-foundation.org,google.com,gmail.com,infradead.org,suse.de,linux.dev,vger.kernel.org,kvack.org,other.debian.org,googlegroups.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	SUBJECT_HAS_QUESTION(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

On Wed, Dec 16, 2026 at 15:17:24 -0500, Josef Bacik wrote:
> On Tue, Dec 15, 2026 at 03:55:30PM +0000, Lorenzo Stoakes (ARM) wrote:
> > But it says spurious - 'they share a class because reclassification was
> > skipped. The class name has no -NBD suffix, so nbd_reclassify_socket() bailed
> > out on !sock_allow_reclassification(), i.e. the user-supplied fd was busy at
> > that instant.'
> 
> Yup, that's NBD, sorry about that.  It's the same thing as syzbot's other
> report, and Brahmajit is already fixing it
> 
> https://lore.kernel.org/all/20261214084930.204893-1-listout@listout.xyz/
> 
> #syz dup: possible deadlock in btrfs_search_slot (4)
> 
> Thanks,
> 
> Josef

Hi all, if anyone want to take over please feel free to. I'm clearly not
experienced enough to fix it properly and taking AI is taking far too
long and at the moment generating wrong results.

-- 
Brahmajit Das
SUSE L3
