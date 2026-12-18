Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797606209;
	b=a8fK2M17gYxcTvoUVf5h8ZSCqpiunYkZGYF1Kt17p4GIk8t8GSQW2fSCa1XhpBZOcGzx
	 OeQmIMNZEWTDiVxVY+FGWOGVmPW9SXh9II7+CnuZhRxZYPP+2+3v1Fs6zE1lMIyyuglL4
	 uh5Th8fV2ez/BKUA6WI2qlstWaj7mgfuL4yALMc0Qr32UiNU3cDXgHu0HmW9hASvmOxZy
	 +eMNcX5TIexHWWTknW6bd/ap0npWWK2WPXP/RqWUOFcqGo8PhS1xEuCJKSbFzZtG0qFdQ
	 K9VVUR3j6xZPgT0UQFNRz6LgTuCuBptZODefMDQOqxILP88JP0szSAdShdYBIS3JvQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
	b=NUQNNFwiJusEG1lPbM761039y2JxuDamzSf9CLAXqxcTWgstHertk4RiJUvMX2NRZIAI
	 nooHOU8Tl3Mkyq/HbwfiXi8RFMtTBtjB9SN62KEoNx1yLH3DzvP8t0uCeN3HEJpnJXYEn
	 wjSnzhnBIIWmpHhaNk3VV0RLXDG7yAhUgPMusARcTDS0DC3SNwn5EmVwx1qkHK4WNo7UL
	 dvXFRKJeFGVZY54iA4rs2G3IKUO+olJ9xYaquEUiSBrHTnz7h4nHVzGZ6o6vLybJpCSu9
	 MDZoxPYeUbU9Zpl/I3dMUnsMoGg1WTnfd/gua7a+iCpjIWWJlxhgK/U8wkpzy5Zr3IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JLOxrCNb;
	arc=fail smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E35606A331
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E35606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JLOxrCNb
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2335753a12.3
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606207; cv=none;
        d=google.com; s=arc-20260327;
        b=mHMcCwFdEBGjIzU+qPU7Wyi1Wu6DRrbJ+UEpjp8RYQ/YF0WeKCj9MN/Sfeb0Qc73+L
         3/31vNaHB8bN0taUJdHa2lsalEJbXPOUkBlsZN8svit4bWAW7T4+T7f+xKcgXnutBmGB
         kK0BEdRmsLgSZR9Pokm6gdOzyKeAb26IVxgIXdw3neBf61ujN19YMpZ6jB8/nYy8FmQO
         Bl9AaIc2V3ZSk5MGLnE1D/Q9GRtmAD8zoIfgyB5lHazm91ze47FALCePc3X8LDMcg+qp
         P6ME5E8mBpOeG9Dihyr0vHNKkircCxYSlF3xBneMelQJPbEf3J1MLlLlFjL95x0TQKwT
         k+rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        fh=qycz4vJEcZuTC4LLSgu+r4Ywm4A/lfz5S7rD55A5Lj0=;
        b=byt14+uysc1CTO+neuYv5VUHl0MbIIRojbehbW60ekgXy5y9xP+8NQkRcUp69sRdBZ
         thdtqGo0Uy2GOs9rOXDH4ieeKv588EeTyUvjIyXuliqtVV/6gjC1ZdrEFi4JxeC2vMj+
         862r6zZYCgelQmMmHvDCR/FsqI+yt1bN94E4PIYi6D8imimS4K3QgFdYWdnldL/fmUa1
         3wuJzIUw3aoaAUfjLAwDDeKj+s6wAETxpIPvLrGO9t+8oDYOVn8Di4xBMQRTvPC0WC/9
         J+8MhCEyHJrfuwyQ5byo+G3oSQSzfehJWQ7CkuIAXrhu/Lj161WtYENhDGPuP9RwrrOM
         wDXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797606207; x=1798211007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=JLOxrCNbuPQWZX5wNNNdWdlizdGeeJ6D/TO6jYYZ1jxePxZnLZfTVdcwbxCuhVpVmd
         +8YEGJ9dXbMedO4wH/ogmN123gqsJWZH6feUehbZu7rvjU85kJD4PRSl7Pk+hTrGZNxl
         +ksvei9pgc0Gqz3fq+gDcZvwiRmTTo8NpqIwlka+tVBoLXm+OYjIPVthoGFulhDPhov9
         VarW1T2k5uJYi8aSJ2GX12RjIYlys2CN3mYVWBIZZf7oRSfHH+GhYUgOt/aRd5YvnAoZ
         57uXaoc9nSjGSxVUyagdTKQHy3AXaEup7H3z1gPHlKaE/EidOQYYvedHSG2cmvX99ZC4
         WMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606207; x=1798211007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=zrLGLjA/gsAFaaEpvImn2b7hVIr0HPbKX3ALOnLkS/WncrgucZuCwIjSAbOR2V/wdf
         NasLc2423+AojUZM5SjRUsjmSedB7Uh99ZMUhTQqy+uLOIIOqo36HLI6cIlxzUeZcOvN
         Z9kq+7x+23l8I8JkTew2Z7oReGiojhMSTtnXjNNQ0+yXPkOjb8oMtQnTx2NBclzD7URK
         vzf0C9OdW2O9hvWcKiUfbC9SfwdWOQXbwlgusq32mAh+9YtKjJrT4AQ4KtQBAv1CO1CC
         LuIYPHk4piNOb5OIKyejmLpKm0c7QJwvy0ClpZiwX3pJP4NZa2MbfuONdiv+diN8x3q3
         zPPg==
X-Gm-Message-State: AB4q+uE0JV/Arymt3EvQRvmO0TmePwNjSeZzXJy2d+VbeB9n+4XCVCKk
	K/7wVR54VfIvxPVCbRUUzCjwpVjOK+6UE9fWTtTyaKJG9TAv7gb2WkCJUXHauqHeQ1CfZFH1pCU
	uPILaYw64XQ1VAwIX6sKthUxyboZf+wu0Y1qp82RvQg==
X-Gm-Gg: AZFdTZfeS8ZrM8gW1iWAzZcONK6zGTCs9IRyPZgKKEUWOz8kowGijbwRlB0YSX7cz2S
	UL8fDiY1UkZ1PdFvjM/rDt2tmrw9LiTWCrrtFgnJx3biS6sH0JO7wihKGqwtWnc/osAiqktxvLd
	IvrZY9KoLHcANH3JyfRojnIUc84V7oTso96GKF3aXIykWRmjNnqDy3HDujfeLZcLEPqhGU3Ns+G
	v1DszVIedvtubeur5TYb7NJFse/pJjphyLFDNuArVq3zqYZ6mBuUilIHN3IXWxiKIIyuIrH+Uuc
	aILndqKXnWApOY2OAKJXEgKCnzsaU0V9+dDlUUn7/LkxpxAB8QD+qbVqBRWMI09R0YNie3gQDFM
	mC4TzN3T3bL/Pb/0MDOYQnK9+179VsMONCjUOxHlSmaijWKv1eENF2ipCNz5iTLers2L30/uUcI
	4ds4df3LCo5Vz9MY3GP4jSvBD7Yyl4wXe1DMtPbalFX41pKSPZr6n7PyCQWKrx7R0ukft2
X-Received: by 2002:a05:6402:c50b:20b0:6cb:3a38:6f35 with SMTP id
 4fb4d7f45d1cf-6ccaf496c4dmr1197364a12.9.1797606206560; Fri, 18 Dec 2026
 07:03:26 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218080359.19123-1-frederic.nass@clyso.com> <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
In-Reply-To: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:02:58 +0100
X-Gm-Features: Aa3M54q9Am7ASui89YnH42NPP7QU_nHRd9nO2h4-VrrOT71-6i6odn9biKh7VpE
Message-ID: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Tian Xun Ng <luckilystar08@gmail.com>, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

What follows is an LLM response to your message.

On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
> What follows below is an LLM review of the patch.
[...]
> The last sentence doesn't hold for block devices on current kernels.
> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
> generic_file_llseek_size() only takes f_lock when
> file_seek_cur_needs_f_lock() says so:

This was true from v6.15 to v7.4-rc2, but it no longer is. The
condition quoted in the review was the wrong way round in
da06e3c51794, and that was fixed by

  1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

in v7.4-rc3, with backports in 6.18.y and 7.3.y. Since that commit
file_seek_cur_needs_f_lock() returns true for a file that has neither
FMODE_ATOMIC_POS nor ->iterate_shared, so SEEK_CUR on a block device
updates f_pos under f_lock.

The patch is based on v7.4-rc7, which has that commit. block-7.4 and
for-7.5/block are based on -rc1 and -rc2 and don't have it, so I
suppose the review was run against one of them.

> So with this applied, relative seeks from threads sharing one fd can
> lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
> on one fd of a null_blk device, starting from offset 0, three runs
> each:

The same test on a loop device gives these final offsets over three
runs (8000000 means no lost update):

                            without the patch   with the patch
  v7.4-rc7                  8000000 x3          8000000 x3
  v7.4-rc7, old cond. (*)   8000000 x3          4006557, 3887625,
                                                3795021
  v6.1.187                  8000000 x3          8000000 x3

  (*) file_seek_cur_needs_f_lock() put back to what it was before
      1448959fe3d0

So the review's result is reproducible, but only on a tree that has
da06e3c51794 without 1448959fe3d0. For stable: 6.1.y, 6.6.y and 6.12.y
don't have da06e3c51794 and take f_lock unconditionally, and 6.18.y and
7.3.y have both commits.

> Can the commit message say what actually happens, and that the
> SEEK_CUR serialization goes away?

It doesn't go away on a tree with 1448959fe3d0, but the commit message
should say that and name the commit, instead of the vague "where
needed". I'll send a v2 with only the commit message changed.

One thing to be aware of: if the patch goes into a branch that is still
based on -rc1 or -rc2, SEEK_CUR on a block device is only serialized
again once that branch is merged with -rc3 or later.

For transparency: as for the patch itself, this was checked and the
tests were run (KVM guest in our lab) with the help of an AI coding
assistant (Claude Code).

Thanks,
Fr=C3=A9d=C3=A9ric
