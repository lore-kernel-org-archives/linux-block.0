Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428540;
	b=NWc2MdODU4LmOan9PY2rhPWBf6oxeT+lmMbGDacCONM6upOVNWrA883mgPvO7kaKljQu
	 u20JlC54QrzdX1N03f1CXZiCh/3fhKRhKoBgrkjFzfLU6vqrIDmCe7/CazU/sFHcWIfLb
	 h+qDVxTTcFKEenICBeCFJlYOgHo5b+tJpauQFgdM3y1Se9HilAXDRmkxysTqoa25Tk1Kq
	 axWAHiHW0tGYIlvIM9yaUI1GtrkBW+azQfE5L9ymcA3r/jZOI819PtjmcWbRxxActKdpi
	 1/gHLh4cgOAD2UHPRWlmQ6owkYLk/cqn99I6kgdpQLF91A6T4bdZ/oaMeFueLBxIs9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
	b=hd1OAeJ1vPjM77/sNRG4BGN60Z2GMPzJdafoPzUeNd+9g00sdfMtMZoarYMD7ig+W8Pg
	 qYLfiqF/jvtvIbWA58veT8hqvher5hSdUp46vQ0UJH736eSA9HJxobKAl+zbQus4fB+H7
	 4Ey8Ov9pxrsIgyCUUaIeFMazyeXBGRnxH6eLd3dBQamMHJla/m8z/jbeUlXw2L6K7/s3B
	 1bk29w/FX4Pdxb7pANugnCpVMeSIO98NkVFlN7Imn7/RrtwHeDyTjZc/z58dmY96M30yq
	 kppNiuQ/cktCEHvVgavWSN9YrfHaLE2def2QuDWNPhaEpa9o/JceyktgJY6Y1Irn7og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=MgRyrIlK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450E3606A321
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450E3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=MgRyrIlK
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52b17b9a08so18540266b.3
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797428537; cv=none;
        d=google.com; s=arc-20260327;
        b=d3WfisjJK6gnjnhIoaFnLgyiJ4uEfHLIl+cXsUtWIPYRSejoxRlWGZjE3TkpaB8jIh
         cqAqSUbGCFkxbyftb6SkA4uYFvHnjmEUZwnEDazkj+ahMHjxlvVR9ks7wGJkEIgmd47g
         yojfkMJR5j+sON6yZcEmJbZos1JQMT2utfKcvkb3RX29VPpwDqstppoE5z4S0+36EZny
         NQSlKOrxe0qPfsErc9D7ojb0IrcnL9BR2jPJx5VgJz7yPewxxCPDEXMGib3zMwxrccX8
         aHycxKgWMBPOjtL1Ig5r9lhtcmIAgbMbnEPI0Z946+ChetNbdV53f69lx5eCaZCuHYTv
         OOzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        fh=5k3cHB+QYjdaBnscAMQx1EjkG+/bsLFGslfmHO0CWms=;
        b=kz0blCcw6zzew7/DafgsYLWCYcVHYFH3SsTEcAf+boxB5sQd3XrGuQ8ohnDjwrOmhs
         2Ot/C/yK89O9fdW7TlRoU1lNZqQE35zQEIT/1Y5Aq8g+K6YytREE3ZCV+ctm0kN/eN8o
         VSz5iEIGQEgAHqJnLX7DnZOJ0w8tonaaC4mE928sAsnxPdLXGK9W8vnfopWZrWqHQUKu
         k+yZlNSQ3ydHRpYHDc4LoJdkV0+duDboxFteL3TfUQTHW4BeZK7M4GPXZey6w2L0YXPO
         /8FlYpWTLkmMSWOUlFHHTDACzv040IMQw3ChFmfVNPoJ5SmHxxmQRiH+8fUSqf3ooguM
         Hc6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797428537; x=1798033337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        b=MgRyrIlKhMK60VfrCvsolH8fdX0/3Yn26nTSunc6BgNuRXOknhgQcZv/0H1CQVWxcW
         FRJCtQjrLw/jGtZVj/TfWhlaTmZMoIKR2s5t0kgJ0mO3fglQ0PPEbLJk13QkfN4pvrwT
         5lgCmQ8HvmPwA17TMna44IOaNUKO33khtyfukTMQNrEkH5GAD01YQo5D6Cf+U7fjzawB
         OVpnvSnsnnpBd0OtDcgtTSdNAtDws8rBC1ZHQ5rjy+GeVxHyGwa6kZ7wAR3Go60dPpty
         eR/8DCm48oZwhWF7MZ9w9nmCdBWi0qMcRw81yvmLb6TGnTmAxt97WFdK0q8i38QUQ6Vk
         dNhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428537; x=1798033337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        b=VpeK4PKlJZ3a1Q7yYiREJg3Z0UolzDuEDjN8xQesrKreHSV+ZY0ufidR+9Oqxay77h
         vfYExgm0c3LLTiV3lFcLl7OMCyN/i+qYKVRxdAgJV55O2WhxKZvBUmWbNLTb+CSIgyr8
         qGoqMIUP/jh8dJqUdPFVE31n9YR7cfF0mvYJpo556FXuJQVPUaqiIj2AAv7F3UUNm1UW
         XPV+yrqXUcA+SZmyZ/WvgBnoIrLCJMrz8kCxHFakXh/ZsfIdBvAEqGnuVPAnR+DHaBy9
         U1BIylg+0MkqaMRZTIihARKU+Bsube11r3VpxDl9rJ3ZorESP34I/k9wTmH0QRX1QaPG
         dRFQ==
X-Forwarded-Encrypted: i=1; AL+hErGxv4sEj6+u8Vw1c4WbgPAU2Y3WElAbXT4M8NjhBY33VaehxTXV/Jt9ET3b5ssAHh8PTRf5PbBSGAHHXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuh2RP9pcKI6dZReD/62WlAwSt2Ufdu+Ue6BQdFyJC6hYg6hct
	8e3nz7nq0K6CK4glwjGmzM+CpnqQc4OZk6LDQoP1jCEU0LFZZ7iTZmmNmlUrekskPwC88sukx/u
	w12xsPN8l2SEzLJQI0kRFW0wOEzqlrlGMfJwYsEZyWg==
X-Gm-Gg: AZFdTZcN398aC5QGyXF3L+3lXVUgk8sXqqw0zYatB7cdXgDGcr1pJp5gAy96ZLJgfP+
	L83uwKlmQzfN3TGQ/mCiFSw2tbPVbr7TzmGb8GOZq4Jj5hDt+IeDgArNJhG7IpfCurTsKGQLqK1
	41l8zD8Y/xciLUa2NMYbXfVeDL04Bzaiun4zv8rn6C9dgaXoEuUJLTQP8TGyGrG6zju7rVrru33
	vq9ixka+ZfR7d6TR057UYc+kjNWVoFeFrQwhqlLC4eJr+0ohaPYY1NxhRJBb7KONgCVpN9cEfBU
	1QgD+Qc4bWq5m1nY5MOCZYJoaLUS45JiBLcfOKb/d1zHBYpWG+hvHhCQff7fBaYktHUINOcq3lY
	vi3mqg22eP/GNEaNwGhlbxamUi+RRLHuA/KRr+rULp/V3xf3dFE0lpLNMug==
X-Received: by 2002:a17:906:2814:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c566e432953mr281833166b.1.1797428537512; Wed, 16 Dec 2026
 05:42:17 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com>
 <20261216131331.GB3279@lst.de>
In-Reply-To: <20261216131331.GB3279@lst.de>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 14:42:06 +0100
X-Gm-Features: Aa3M54rz_3RSkuxdrqTS_nAcfY1aNY4nijirevScXEWmU07urWOE2kGqAaFqpzE
Message-ID: <CAMGffEn1SB8TVYRTJgiLfF3BQF0gvkEL2qi+-d_iAZ=0JRBihA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
To: Christoph Hellwig <hch@lst.de>
Cc: Yu Kuai <yukuai@fygo.io>, Song Liu <song@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Li Nan <linan122@huawei.com>, Xiao Ni <xni@redhat.com>, linux-raid@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:13=E2=80=AFPM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 11:49:07AM +0100, Jack Wang wrote:
> > From: Jack Wang <jinpu.wang@cloud.ionos.com>
> >
> > queue_attr_store() freezes the queue under q->limits_lock. For md this =
can
> > deadlock: a bio parked while the array is suspended still holds a
> > q_usage_counter reference, so the freeze waits for it, while the suspen=
der
> > waits for reconfig_mutex held by md_start_sync(), which waits for
> > q->limits_lock.
> >
> > Add optional ->suspend() and ->resume() block_device_operations. When
> > present, queue_attr_store() and the integrity flag_store() suspend the =
disk
> > before taking q->limits_lock and commit the limits without freezing the
> > queue. Other disks behave as before.
>
> I don't think adding new methods here is an all that good idea.
> We really should look into making queue freezing work for real for
> bio based drivers - i.e. don't drop the freeze protection after the
> call to ->submit_bio, but find a way to do it on I/O completion.
>
Thanks for suggestion, Chirstoph!
IIUC, you want to hold q_usage_counter until bio complete, so we may
need per bio work at completion in  a bi_end_io hook?  that would not
remove deadlock we saw above, so md still need some lock-ordering
fixes we tried in v2
