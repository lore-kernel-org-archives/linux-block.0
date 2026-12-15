Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335921;
	b=LeOBwjflTRvbSrUi2Nslk6dYVi9oN0ilSyqxykq1Cdn0FM7VwyYAWQcoAuHCEhoRS8h2
	 CDxnnwXLkOOgYNWMzLo3le5FM4gTwfW6AtAiznRQVcOD0OkAbDNDGy6+rzb5AS+rBp4EK
	 q0aA2o6baCge4Af1Z1vndjkAdSV9GyLiLbMdlEccJW5UBm6XfQlTnfzo7P2RVXotMZBIR
	 QXewjeFkI9ULvh6gyUbUP/fA8meAHtbdvKvBjJjoNI3cIjTLLn4SVIXdz3miP0VDP3UMr
	 HnQz1Wzqlk2BCXHfHQLhaXyCmSuhc5f1p8Ryzc6FEpdnpitvHCh2vUzwzGk9f9T/NNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UzCba6ix+rqeHJjcvkRI7+XCRdgLke73W2LH/f/LmE0=;
	b=5jeKp6516dMLUshE6RYbnxkQgZ2e6SuiB87Ay/1qhH5omoLnwm8qUH7GarHW1PxRSuQc
	 +mtNA9okCQJwhYbm47zjyYnEDGr0/JPo1fDOu6QU/nv274mkFqtpU3LfnSailCET+N1ov
	 npSgAP96SYOT42IJG/bnOACkHePg+Yjag6UFHGQMHQw1dz1ILcWZRAS7QbbzBupDYAAZb
	 CWiAahRZg54hxLHdAMuqFDdqfohYuJmU62BDMWpKlOFAzGhdKHtPyUm7SgdcnJA1iQH/8
	 rVsewAvlGHSA1BEQYDXPmoVZmyKCOsx9mIFr/9ZVckNnPAftjCzJ7q/HwT/o9pnI2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILb0vybZ;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5549E606A68F
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 11:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5549E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILb0vybZ
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70b875f6f1fso481906eaf.2
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 03:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335920; x=1797940720; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UzCba6ix+rqeHJjcvkRI7+XCRdgLke73W2LH/f/LmE0=;
        b=ILb0vybZBcf7Z2Ip2vgg+EraTvyE+tL6xczDCxdP5/i0JW+RGYwGzw95Jp95QqlhQc
         waI7ohNmnT2/KLbJbyhKDVHjK0EYPM6IgaXYCfvljwItYjN4Y89GN2NHDALT+tJJOAAH
         63/4cBTijFTNBQ9opfVeBKwxJTv2rb1mdTkbB6OWAYJUgo5AhhF5FEEPG3HCEcDKMXre
         XEDtGqJpIxtmLFheGOH4IP/UVafrRWW2qfx/vIT2k6DHf23OYMilwaLAFm4pIAo6P2EC
         A+r3ZX2A1BFQmL2Qx9e6pETe49UFMoQYO7zR/WL/rBr9YEvD7T6VnanpXMqcd8Xr4AU4
         VbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335920; x=1797940720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzCba6ix+rqeHJjcvkRI7+XCRdgLke73W2LH/f/LmE0=;
        b=Yop2f9QzvYcx+Q2MT90IrP5iRASYgsWsYGEdZeQPQTHRKLyOCBx5fh0EhL9X9beR+X
         j22Ult9TW8Y+8c12p3mDiYS2nNd8etZ/hLQ9okg3BeeSDbGjkmlpDeFjY5WqajmAoB9a
         dHARXG1uOvaDQK8HkjNaOrhWm8F2a57b64VPxDIolKmlpJJqmp7T25de0Xe0s9eDt+s3
         XhHITxonL3sM4o/YKgnac2XnL+WN/NWxvAw9TwQ9wVUZ1hBPIM8ZzNe8McLBRDnYKA1A
         iE6jxjWZ2uMNhHwRMRrXzvehslPIdOp3VgWc6irQ3UyQVilKGS+ewEl6SIUb5N/czRon
         Elvw==
X-Forwarded-Encrypted: i=1; AL+hErG4MdG19M3eqO99BfSPpevgB1oDZZKdMtPXZCHDIta1kx5Tgwr6VPfHgWf89C0sWf0LcAbCC1cZnWSZhQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9TF0KWga1USqlgMVEtnaP/7jWN76jhdbwRDxQUWOhBS44GgD6
	ybQa3X5wJxOqZBVwl16NyVqibcm24Zjyt0sgq/NDFhuuZbEwJR3hgif6
X-Gm-Gg: AZFdTZcL1QbwHgZZP5wgRVmnU3L9nj7pjX6pqXAEsFSfgGYMxnmDUI1L5E7aZm2rISv
	j5lHXh95as6flUkzQusSX7p5ndDITbB7fzvbmqAsb06+XRrJJik/tA8WpS9TfLv+weq3UIKX60W
	1AOhlNKN8tgqIwJt4piszdClgO5ZrFZ4Nimgsc4Y8eMFCEQ6hWe1W1fLdMEbAKb7D+fbCEI+j9j
	0iACLoV+H5+eMxHu34ydqtLCfwx646SeAQzbCcL7bya1AYXi4qtdC/sGuu9jOi651rMe/Q+dxvr
	kXm4NuOHU4UcXWXdLAk9jIRuONqtLgqR2UB1B2jVdHENhmUaicZAWfGJIVnIAlCB7+c8DxxiHtr
	sPD907qV6UWsu4o2oOCstmSRL8t8GsZp7MbHhLwqXLVUx2maTsT4DOJ74AH3+r/crk6MN4mMrJy
	0rb6ZK1CLqnnCl3Elv02j8lrzu3czQWadI6oXCQ0TaeMv27APp1WZBWnrRidOu3vzvap4qq583j
	yjUk57jogwQdGLhdz9jD9tFqTW3NKQe5lD0+ozRJ2yX+C7qry++1z+zP4tXcZ2RZQ3JiHu3imGR
	r1qhJ1Bi+AWa/KycdSxlQqbPbr8CTrlPnSgVryzbRo/o9zh74VBeU4gRQrKBYpvPntfTQhaZdDj
	kju7FgUpkgUhoO5n7GTIlS1Qw0GiYSISBaMXuI9TwNjANON4aqM+6YFA=
X-Received: by 2002:a05:6820:4ec6:b0:71a:eb63:f390 with SMTP id 006d021491bc7-71dfa20378fmr1365665eaf.57.1797335920314;
        Tue, 15 Dec 2026 03:58:40 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1478965eaf.9.2026.12.15.03.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:40 -0800 (PST)
Date: Tue, 15 Dec 2026 12:58:34 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: Bart Van Assche <bvanassche@acm.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	linux-block@vger.kernel.org
Subject: Re: Hang in blkcg_init_disk()
Message-ID: <ayErajUFlZxcgFU2@fedora-laptop>
References: <fb203299-8103-4b81-8703-9ea8a1287a54@linux.dev>
 <e09097a3-e5b8-4045-891f-fef6872d756d@acm.org>
 <efe9b37d-144a-4433-8ec5-02af1885e74b@linux.dev>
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
In-Reply-To: <efe9b37d-144a-4433-8ec5-02af1885e74b@linux.dev>

On Tue, Dec 15, 2026 at 09:19:37AM +0000, John Garry wrote:
> On 12/14/26 17:49, Bart Van Assche wrote:
> 
> + Ming
> 
> > On 12/14/26 12:42 AM, John Garry wrote:
> > > I'll continue to check, but if anyone has any ideas (then let me know).
> > The opinion from an LLM about this issue is available below. The
> > patches and the reproducer that the LLM came up with have been attached
> > to this email. I have not tried to verify the LLM output.
> > 

Agreed, dm-multipath is only a guess. Anything that still holds the
old /dev/sda across the unbind is enough: an open fd, a mount, an open
partition. disk_release() of the old disk can't run until that goes
away, and sd itself holds no gendisk reference beyond probe/remove.

The fix could be to stop using queue in del_gendisk() for the old disk.


Thanks,
Ming
