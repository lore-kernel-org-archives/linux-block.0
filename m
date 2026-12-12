Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041505;
	b=AKWjUDh+fcL84aFeoFtXwft0ic8tR7jDs8nwnm4D2Y0uziytMfVXDWEGo7vvcVGWA5pF
	 CqOuLaq2TQJiiIbN7kUl/QAMOAn7df/UMqz//VP+Vtjw46zVm7x4CULiMgdahHQBHkFyQ
	 xhpJQUEf0N/Ac/rSklRONSK398wXqqzzCgvXEIbuPlbhu8i9OBQnNN1tRpJgmbxsvmA5t
	 zc07SKIdQhF4V++kh3Efu22Vkbio52dDHk4rwzZfJW0G5vCIdUamuy4u9Nnnh4kyjBWhx
	 O1NqbJgV6E4fBy5POnn50gzA0ocwFr7dUbttdjaQO0XOwzVzW7VdGJWpgip2pqvbaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m7JbWduVs/gHBd7sIaFrjuPHbHvfplr0Codf3KtD3JA=;
	b=M4NmKWHewzqhNxqoB9un6LqLE8BCykv/5qxNt91IxovVJDdci9hFke+avjRpQUNecVQi
	 qesFzq7XVN3id6fo1tPC8ubz5KBX4d0AB53nR0lE+cqcvTy/2M+53bT6TL/bc9X9On+9w
	 gCB9EcOkj0YVvSAEMsWNfhsHIoZJzHqSznYuTo6JVbj83X5MEqvjKwarTcVW+5o3xXGet
	 lIGDzplAbbbglrxPZNtVyNZrwl7SVzTY9TZjkLQ3YJb/JDilOmnt6u/3sm4FVrVu7HN/4
	 SqgXTuKlDQebbkgnI9hpQ3cMR8W3DyaVM8jaya9YORZ5oL69+uUfyZ9NE3vHM1c7koQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Koehm+LH;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC48C606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 02:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC48C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Koehm+LH
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6e560e00a86so910189eaf.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 18:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041504; x=1797646304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7JbWduVs/gHBd7sIaFrjuPHbHvfplr0Codf3KtD3JA=;
        b=Koehm+LHblnL+ttj4gsun8bBPf20CVNUcNNk0ZqWh16qb4cdiQdj7p8sF+Ly3Lpd9s
         67DXIP2mDdLVK+x86ShpJaqm4ej4vs1WkBrsNagFTV1LA8HfhfHuAjexD3yBndiur4G7
         qr3wQxxgA1bJYcfcU2HNY5DWgp2ChiRDvcGLa7k6oFZcE/JLbIL4YlkcqpwbEfjBfZJ+
         CxEoUkKqTWO+v+hLifQcfwq9eD31PNw0Ua9QMyZEaUA3IzqXPVCxY+HqRwo9cqsfuUDo
         R5YYRrpiynAO29ytORMbJvEL/nOzB7PbOZ9BjKJnTWxlqVE9SpJISCC1JwQ/S4ferwQI
         CQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041504; x=1797646304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7JbWduVs/gHBd7sIaFrjuPHbHvfplr0Codf3KtD3JA=;
        b=hhphFbO6sBB1okv6chS0WNDFD0o7yvrKE/Y1w0U7zXtuAU4Ex/kq0GT9b8NjirtbF9
         n6bK6lHwCeFqJiBahiEDRVopSZpN2PLIRYKVpA3kK5QjC6hHP+VRlvRH2B/42CPMcY7c
         j/VJ+pdblaeRVaGnHR3LIktXs5qfl7naZl4+w2DLKRpBtWKas3nsC2pAb77E9t+5xoMt
         4WefA/g6Yr1Hg7aflXjuYA3yv8zkYXmq45EANvddAe7MhfE+XfOqSomiJOAxXNbTfLMW
         uaRn8LsRX5vSJAE1fBSMEoMSjhH1Rp1BdszZusBRKx9gM1Ygab+Copr3ujiAbsujf18y
         SVcg==
X-Forwarded-Encrypted: i=1; AL+hErHQJoVzyNCvfhAVnom3kLPVZTsMr4q+SkzgVxoOuqg7vClbfRZMQMXEhhJBTwa6qxnmG9X7VV0K1zHokA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+IKc5BTks6iWJ0r+HuwXuVGhPzuI77uSgz4ZfVilKMmrxSub6F
	7r3mFxgyzbv8iIOC1a3B0J5HrdLRVpj3cgIiG2VMHMFa7CY+hNXxdDgi
X-Gm-Gg: AZFdTZdtE4QqGBEprKnjvrV9/MJd7Wlu8Aw/lliffjBbeML5V7hH9C4PcCk/+4Ms5rW
	lP9Cvel4hkr7m6O+39FDG/8IkxqxsCYU0vdYmSiX4Bzqk3vgnwKG7HX0aQvUA41toyujwjGouwY
	cPwMcNA2tUp/AkZiqOA21QCy/M4LYr5ASonMVK/1v3IfEHIYT3RRMzafHaLvvHgGK9PPvEJQoQw
	LTXoglUnz01fHKmHYHLguJa7xJF5kfM5pUMj7aekcirPCLZk7HtEVCo5Y//UfuhT2frnv6QZL5V
	J3By/XXrzSwxFv+m8Ozvu3lAqwLN6xDyqOI+Cw+A2+aBYEKx4Ehs8DI9gwEnE3C32EYHFyYrVDU
	l8h4wZnm43RkdA9WjY1OD+GFq1XqaEKL4cBtbIakb/SvdrhcipKJbzq0q+guWXCGsPZ1FTxa0Wh
	spblmSkxfawu9k/HjgTQRkc/ZVkVoEzj9z0DmJQj5kwDD8BN2lAr057QtsnocK/bUzprc6KGdCj
	VBW9xDZk/ujHWiuRyv8tIfPpeqfTsl71WyhJtnqRNarS8562LMGO+GQ0e5UcUIJu0eV2dXt28L6
	hgb9QF9Ow9YfHea7fCsM18pWHoczCzczdzA3hqzYfu/AlWB5hzcuz5pu1OPxMZsQIKk2x6I3PLo
	YrxjMs9dSnnTFfRvNvGnLjhiiwoFBUj5YgQzsdJKYVlWBVp9B2UCvuO4=
X-Received: by 2002:a05:6820:1c93:b0:70b:8831:8c5e with SMTP id 006d021491bc7-71c5fc069famr223541eaf.51.1797041503703;
        Fri, 11 Dec 2026 18:11:43 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc61ae8sm537091eaf.12.2026.12.11.18.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:11:43 -0800 (PST)
Date: Sat, 12 Dec 2026 03:11:37 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: luob87709@gmail.com
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ublk: prevent opening or starting a device after
 deletion begins
Message-ID: <axytWZ8L8X24H9tJ@fedora-laptop>
References: <20261209093137.490-1-luob87709@gmail.com>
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
In-Reply-To: <20261209093137.490-1-luob87709@gmail.com>


On Wed, Dec 09, 2026 at 05:31:37PM +0800, Bin Luo wrote:
> In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
> calling ublk_remove(), which runs ublk_stop_dev() and then
> cdev_device_del(). When no server holds /dev/ublkcN open at the time
> ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
> UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.

I can reproduce both issues with a selftest: START_DEV sleeping on a
device without server while DEL_DEV_ASYNC runs, and open() racing with
DEL_DEV_ASYNC followed by FETCH and START_DEV. Both pass with this patch.

> +	mutex_lock(&ub->cancel_mutex);
> +	if (test_bit(UB_STATE_DELETED, &ub->state)) {
> +		mutex_unlock(&ub->cancel_mutex);
> +		clear_bit(UB_STATE_OPEN, &ub->state);
> +		return -ENODEV;
> +	}

Is this needed? If START_DEV and END_USER_RECOVERY refuse a deleted
device, a late open can't start anything, and the device is freed when
the file is closed.

> +	/* wake a START_DEV waiting for the device to get ready */
> +	if (file || test_bit(UB_STATE_DELETED, &ub->state))
> +		wake_up_var(&ub->nr_queue_ready);

Wake up unconditionally, the waiter checks its condition again.

> @@ -4672,6 +4679,10 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub,
>  	if (ublk_wait_dev_ready_and_lock(ub))
>  		return -EINTR;
>
> +	if (test_bit(UB_STATE_DELETED, &ub->state)) {
> +		ret = -ENODEV;
> +		goto out_unlock;
> +	}

Looks correct. How about moving the check into
ublk_wait_dev_ready_and_lock() and returning -ENODEV from there? It
covers START_DEV and END_USER_RECOVERY in one place.

> @@ -5256,6 +5267,10 @@ static int ublk_ctrl_start_recovery(struct ublk_device *ub)
>  	mutex_lock(&ub->mutex);
> +	if (test_bit(UB_STATE_DELETED, &ub->state)) {
> +		ret = -ENODEV;
> +		goto out_unlock;
> +	}

Can be dropped: START_USER_RECOVERY changes nothing, and it returns
-EBUSY once ublk_stop_dev() has removed the disk.


BTW, the selftest passes with the above changes too. Could you send V2 that
way? I can post the selftest on top.

Thanks,
Ming
