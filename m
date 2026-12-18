Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602421;
	b=flAyobw/uh67XG2gbrZKdta6RR2zBgFaG/AN0i3TbbGWHS9yRXIuv2v9AntGKo/VbNTr
	 QvlysKRZeHMNLnn3NEso22ABTkn2MUC4/U6fxxtk6Swj56ky7pe33UEbc3YOQ5Ljrt4jk
	 ZC/9BzXezbIU7FCrEvYJfpbGfyOF08VFI0+TapBO3X7qs+NIxxlJEDCPFO4IKw8/5tvsK
	 8MFQ11rPTXVlKEoykDuNcDDk86v3GG5Eh9wwO1oDqIejrpoTVyVl8YvRu/PTFHhOnceve
	 AuVzanUMf313+aAweOpno3KMGlUu45/0irkkHWv+2YLbFsDmoOyAzN3NJiR48pux/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
	b=vq5s+D/gJUAV/VPTV8BY+1Jr9VImqrFO9omESdtDPoRZ0In4E8sbH/BlojT8m3ZeOygR
	 PZuQN/ZJT6/RqaoGO5xmxJK1z8C/hY6ESKYCJeFmqmnOilxhgG+CT0/O3ygLtSmEGjk0f
	 z1FqmwZ3gzwWGxmE0kz69I8HKzp5YNpPt6xFogJqZJ8UseLHUnO/RnxDV1BSJXeR4L8Rp
	 CsIEdqnCU7+rYcmmsiygc73E7GPRmN58D5j6Xa4AtjdFoT6rnDP7jr14jD9dgIfneaMQR
	 YDWrn2e0ebaDA0kfRhJBnXXiCu0xLoN9UzAXDh0ITk4/j4V5UIdLkgitZvQr0LdDOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pI1ozs1+;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F79606A33C
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F79606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pI1ozs1+
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso821478eec.1
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 06:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602420; x=1798207220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=pI1ozs1+co7rXw9fh9SciS4Dk7tW1tnzQZ1kycour+yG/Sh/6VbY/LLFNmd7qTjnYK
         8I51Xi7WKa8f2wyM5yjjMKGkwnF0FJ/2HNO65BVkDb8NdR/Vxq+sJ6loLxUqzrYp6prt
         W1WOW8LQkC5FhhHer6XzXPkjPcEOeAyk5mGjXoWzIoSxoEU5FaBGCR58KzBgbzb+YeqR
         Z7KOrBzPi1EmJkIRUC96lkRtNUXEYxHglDk47w76jwyqizy/RINgCgT4gcnF1zje7nfn
         tHTE3gUKQa0y0Z6PCl53vsQ/TmoL4vww6quCIJOxdPO2ohmDiA4erI+yAQBEV/HyX9n+
         K2NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602420; x=1798207220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=kdoSKpglv+0/aqPRtKgpDNUZ+QhI8JK9pnF3HY48RnauCWnXJ2yKAdbfkv8lLTzW25
         A12vv485V0/Aed3760ua5N3w232uo+PBrAY7HO23A1eZsXOvLyjKdVTDS/fOo8Bwt3DF
         BVy1EoiAdfR/oxOGLUslg/C3hwFSkSVzGCQZSkRlfDF5NY+s0G8ZLYXo3Fqbg9oI4YAc
         lh7U7Qj3gW6D4IL4yuc9427OKgds1cmUQHaN4BneQAhtpYYJeYWVsVqqA3/t8kv456Jj
         pZp51NIiFoF9clD45pXeC7hqEec1/7O5esCp3rkjtO2Sf7UOpLoQKxLYtxa3XbJbhB0V
         IodQ==
X-Gm-Message-State: AB4q+uGVQx+wp3w+g4q3OfWOEdysdEYzWEdWq8rYoKiV/jVdXWcz8EFT
	4Tqz4RoZVKUdWxV2DTbsMgEc3+/qtm+rd0CVppoTDua23fRD2V02hrf1Hozbja4hIn8=
X-Gm-Gg: AZFdTZdnoOsXCAm8nrU4LG/incFStVIsefnteIY/hKY+rZA6//5fRrghl8BJSB3W2b3
	lAgKyjxfK8DRuqvsvBx0Muq7YR/XB/L5UC+12V8oXqDH3b5BGCDzh9xfOL5Iyr+3EwnGEdMYkfs
	5MpSz4g66gjFFi5GOzNb6b83KAWcMvIYdLeRCyknEtw50g82ErLQe83PYtkRYsdYF3d+AgOQoD2
	FK3d/MRiTVx7LOXgFnfDJOoqo0IhAhSdKuk9ogyXKotBIRKSGupSmIl6lt9LkAC022sRfdl3FcO
	LxYQ3tW/L/l9n+oTtrhFB0DP+YGBGmQ7HBoto2mWvlJg73vYHh/rACASBrGVi765M3kuCmKAs9d
	kokoJpUybPAwj/asUgxiFfAOrFUfgVTVzrmG/DiqaB+HaOtZUXOhtKE1458sJ5BAPECnBP8/nyI
	JPy61d3VED7ojFO1Sk1h0Z0qF5/FtPs2G33PB0L99BzzDHEMiFW3vR8kFQotwv5iTfnaynGbpN7
	ZYqEpSvU6t2pCs8n++ZdMX5jcNXw+keH0+XydYo45nnfPQLKSQSRGv9x6AS42uBfzMmjTFZpeaB
	jz30gMhnYfEYDmo9q5kZq1XdyuXKSuu1zVDsILxrEDg6/W2tB2epGSVkTtlHCVCoMwUFaP+SLzk
	P0mFMAc9RJypja+NlWa8IKDjobq0SA2My44tB9GhUJPI2DuDyt2xZZb1POfmexTG8be2JoK4=
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr10036874eec.8.1797602420234;
        Fri, 18 Dec 2026 06:00:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm28610306eec.0.2026.12.18.06.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:00:19 -0800 (PST)
Message-ID: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
Date: Fri, 18 Dec 2026 07:00:18 -0700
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
To: frederic.nass@clyso.com
Cc: linux-block@vger.kernel.org, tom.leiming@gmail.com, djwong@kernel.org,
 hch@lst.de, mcgrof@kernel.org, tz2294@columbia.edu, luckilystar08@gmail.com,
 contact@tobast.fr, idryomov@gmail.com, ceph-devel@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218080359.19123-1-frederic.nass@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> blkdev_llseek() does not need the lock.  It only passes the device size
> to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
> size of a block device is updated under bd_size_lock rather than
> i_rwsem, so the lock never made the size stable in the first place.
> The file position is handled by generic_file_llseek_size(), which takes
> f_lock for SEEK_CUR where needed.

The last sentence doesn't hold for block devices on current kernels.
Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
generic_file_llseek_size() only takes f_lock when
file_seek_cur_needs_f_lock() says so:

	bool file_seek_cur_needs_f_lock(struct file *file)
	{
		if (!(file->f_mode & FMODE_ATOMIC_POS) &&
		    !file->f_op->iterate_shared)
			return false;
		...
		return true;
	}

A block device file has neither FMODE_ATOMIC_POS (do_dentry_open() sets
it for regular files and directories only) nor ->iterate_shared, so
SEEK_CUR does

	return vfs_setpos(file, file->f_pos + offset, maxsize);

with no lock at all, and fdget_pos() doesn't take f_pos_lock for it
either.  Until now i_rwsem was the only thing that made concurrent
lseek(fd, n, SEEK_CUR) calls on a shared file description atomic
against each other for a block device.

> -	inode_lock(bd_inode);
> -	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
> -	inode_unlock(bd_inode);
> -	return retval;
> +	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));

So with this applied, relative seeks from threads sharing one fd can
lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
on one fd of a null_blk device, starting from offset 0, three runs
each:

	before: final offset 8000000, 8000000, 8000000
	after:  final offset 7981144, 7995894, 7989816

This is the same as what every other non-regular file using
generic_file_llseek_size() gets since v6.15, and read()/write() on a
shared block device fd never updated f_pos under a lock either, so it
may well be acceptable.  But it is a change in behaviour and not what
the commit message says.  Can the commit message say what actually
happens, and that the SEEK_CUR serialization goes away?  Trees without
da06e3c51794 (6.1.y, 6.6.y, 6.12.y) still take f_lock unconditionally
there, so the sentence is right for those and they keep the old
behaviour.

If the serialization should be kept, taking file->f_lock around the
SEEK_CUR update in blkdev_llseek() would do it without waiting for
I/O.

The rest looks right to me: i_size_read() doesn't need i_rwsem, the
bdev size is written under bd_size_lock, and nothing llseek touches is
changed by set_blocksize().  The Fixes: tag is correct.


-- 
Jens Axboe

