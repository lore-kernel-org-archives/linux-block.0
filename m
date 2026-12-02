Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796233308;
	b=eZSmGxo2tC7hCTqLv+OSFT6p6Ug2Etii3h+KwhFzkChWOIt+1A7jDH96l9FSuCoWqwZ/
	 k8vMtJOXzZJW66xJu3IBTyJgGv6aF0rjQjwHEauBtYNeHKOdLz2Kv6ZE78SVKL46QBi4b
	 nmJTtrvTjV6cpRRqlg0BXZF/GJhTm4v66oMJ7hBeTvKZIV5iOCYzReTFPfJvCLLE42ku8
	 cfZzfJbz9l6MZeyF1FYz9PIbbpbqOdzlc44+thafwnsC9+77cTmyN9hC7UamvOykqQLgF
	 oGACvFkWqv1OmbbyKZ0C/OxsTmc3+PV34+APQmEOfXPPzHT0j9axSVxUx7ttn2HVlhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
	b=kO/303koeXFQ+pdgSv9GYeuOyizdv9lxa+eKRJ9gcpC0J4Ayjhdm/2m1eblJYqrCaE+J
	 2JSHv9pN6PmhChaBR8oH+4h+7eRJeTSx6N3Z8YYReZohtE9LYMOOamCqTNrYhX3TRnrpv
	 2kZGg6tqHqDWcdItxvhttrCzezbTuCjVt0+U3j1Mr52Ask1TzQZH2YXy3W2AiNiomY1Da
	 Vg4LCBBNI0jAeDmWgjFNPvjfzqx5Czoijk17TOXpJgW5ruHVc0r7dEgUEWfjWuppPvh1F
	 /PzKDuLnbsJn9kAiTkwBhqP2ArPN+9XysFPVU5nJTbyIcJfIPI+ysl8eNOtTlxuSPfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0;
	arc=fail smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD61606A33E
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD61606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-53644b28706so184809141cf.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 09:41:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233307; cv=none;
        d=google.com; s=arc-20260327;
        b=juE78E5bABr6R96o7GYhrqgT6Iif4TXPkercR640QLTY5AsmOXI6/ufzRBHZd9cv0g
         1XNWcC9yQY93s+kjS+kgwn0q5d4EmFHeOg1xMMbWi5Z71Ek4zUQwj7E82KhnDYWU8tR4
         spiOUY6Qgtfvh8KgDhjFQY5mz1QzGNdXciOfL5Pgbn45rGxz9ZxH90rcdGh0MBRQvMMH
         /PlfZpq6Hy8V753UJoB2d+iarMMKkw3uf7Wzf70rJEdJxkFJf1iNn7U9fsvO2FW6XZ5X
         Xc3wdleFcUp5LrRUK7sxJwIX+jQ1/i+QrlmULvrNSw6vVRRi9EudPBnDr1kZ2VPQtsjr
         yuFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        fh=VagLeOw0fX55EQyVudjoRWbmqqKGMsppZjWt13fZty4=;
        b=r8RZHd4+Z7mnXOH01P+rk+UxVf3b2dHc/xCpsMU2LfWSuD7jyXz8E/A7Q4fptakfhv
         AQSsDy1veaXvfqRiZEWc94VJslVQDu2aEThVC6yTVG00O4DOO7kJKJnCLuUpy7TfxzzR
         B6jzqZzrQDX1nDSi8JLKzypS+Fl9h94TCYqe3dcn6/+r1rqNr3XDM9HWDnjC0AaAtNuT
         bQ+xXwZqmYbnindE9EYytFjk7yqxjNykGBFQe9SKp+ZAb7UfpIgfA2Rksl5uPey6/fJ+
         fY2vgPKph0CTsUrJ9obaFOOKsUFMLAhAWFtPW9dplKdSTD4Uq033wd+9vKdOta0J4fxD
         u1bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233307; x=1796838107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=XuVa3aM02VsA+SxDH8/K03AfRIrMJYZuZIpO3q1A0ZTdn92zWpEg6RsNCJOpZEKq9Z
         sYR9Q5ALe3Nn5JT3MY5aNOx08YK6ME/8n3BQs2QQ95UFlCbdbH8jTvxE39g58zRvrKjP
         VbIFZvTNrro40kdJQDktz/z4EjXacPARHa88OGvwkjm42edNt4o0YZczUUBF9GZDzawo
         syEcgeByXEEkUTHCpg171/t2Eow2E6JPI0kYzPz8a/ikX27xqnsXanSK+eR/nyu8d3XS
         bTCXQvbEY/taHxxqpBdhbZKeT7p6ic89ucnE9bCTNjcoxlAr7QHajkvCLRExqoIXM7gk
         GGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233307; x=1796838107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=eHxSP9QwirUcnFaf3oQWANz46fnN0mJx5vREW470hlu1wsNJ1gIBmF/uhW5QosS9H9
         xe/NkkkFVWTRv8lRNfGnwVypjI2g9nlciQEVR4w7jV4UI62BUwkO2IcVQkbaWjf71Jg1
         koZ7zhNyl+ilMUSB2iMzSI6US1vl2tBMORR9fGpHgxoa+KkKeO/WBPsAFOwREK55n7LS
         nj5AJu/ycjmnWYYOMZ9VMp2qAzt6DWSQQ12yLF49rY78Mk5F4mhJl8+dzoe4NMe4v1N/
         3e1kOBZ7feHk49o1TzLm9PIFUuZt9BaRYJ7vM9HciAcLVQOcUkNVP52j44Pt8rN8OC6r
         5w6Q==
X-Forwarded-Encrypted: i=1; AL+hErFEo+l90gH0skJ188wFKnxQa7DH4E1OJ6gfFl6YMZlkKBUYWjsoRKXMCVGS6aj6ewLRCq+I/4eYkvujPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+uOlFrnHYZg9WgxRJHwJOdCJ2UOIc+wVl9rzwxtnSFrpjfhpCy
	15H68G0v0l+g03wU1lV5tftphXuC5EwBAl0yR3fZ1eRHc0owFUjCov1GMtnhMh4OYwqdKx/RLYz
	v/1zx3iQFYbi5HLLPbI8s+y8pLF49bjU=
X-Gm-Gg: AZFdTZd5768+xF/JpK+ybi9iPGbT2QRFTWz3LbeNrPv/gmaBxF2Y/BX1zv1H1VWx2hX
	n4B/FcFDbNkb0JfEYTCEGX2ZN1fqIZlD+JaB2wRZ2XcfQ/98dF413iV/bIZIDTU2a4whgWFPpep
	mFuIOHDLfK8TyBJkJuydu9NmYV5WctRYlA62FaHxw3074wOaSQK2O2mwzqq0fx/xVPO95irvOVo
	EQ3cztoHWwImByS0Uf4uCVsN+DkvjgP9wqFezM2PjPZdiBLHTae+RGWOZvTY0Vyn/tVJxZf7d0c
	+dHzwL3UXrob6xL83KmPXVYtf7Gfoq4mz/Uj/5EERFoM3lc5+loBfKbQ4e3QsgDlwebLPaRlj7b
	Wa1R6jsf7j4BVwuksKVwr7/d4QdieU7lisZUgOqoTPrcbinKfgvSagC83ZQ36yYbD94hHvHRp3Q
	NdXedQ
X-Received: by 2002:a05:620a:19a2:b0:93f:5f83:2ca3 with SMTP id
 af79cd13be357-949bab4704emr7052779885a.54.1796233307351; Wed, 02 Dec 2026
 09:41:47 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 09:41:46 -0800
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
 <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org> <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
 <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 09:41:46 -0800
X-Gm-Features: Aa3M54r3BNVOJWTzP2UFQBlD8JFXD8rQ_yFUSj65eZTI11dHxB3tCcVndJFvuI0
Message-ID: <CADjmwVWfQ6wYqY02JiS46yOUknVC7Mgu6F=6g=YYETxn+7ZrgA@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, please feel free to add my Reviewed-by.

Reviewed-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>

Thanks,
Thanh

On Wed, 2 Dec 2026 08:59:00 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/2/26 7:18 AM, thanhnguyentuan2007@gmail.com wrote:
> > Thanks for pointing this out. Your patch is indeed more complete =E2=80=
=94 I
> > missed the dangling sbq->ws in sbitmap_queue_free() and the
> > init_alloc_hint() failure path. I hadn't seen your patch before
> > sending mine.
> Does this count as a Reviewed-by?
>
> Thanks,
>
> Bart.
