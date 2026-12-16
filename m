Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452602;
	b=2/QJnA+A3/LuH8Jf4llQQ1PVCN1NOzS2viraR53e0CD/ziL6fPZ4QVKBeM22bXLeNjJi
	 PoF73kzi2aJFa0/obbbkdZMEDEqRllBmtHDjF5/IP5zOFyy5umI7kpVOtskuVC49sB82s
	 dHh5u/BoHJGD7T23J1oeJD+WHGdnQIRy7OuvmrgRHeY0hmDk6eM9LOyakAtmT3hpsCpNo
	 PLko0ntBif/1r1B7QXvNBSsQUaOKZbhTsEnAdKrRZkQt4PeTWrzJsRym9r+EFsrd54N3V
	 HuhvP4hdyAIOnjY1/IxRBtzxW2ctskOoWinzxWRC/Kts97NMquhwxpWdbazkEzyzXuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=p7WPO3LqwYTX60A5NRkQFf2AfsneyU6HDlKIyIGq1qU=;
	b=y3fNlWnhb4b6WONp7J9BrKi6eVk80TZr2H+cuFJ7RN3oFhkCtOhMLgZy9eaN9rdPizoA
	 LPVBWJe5yy8VJOQuKEm53hIIalWt3lJBhE89TwVkPlYmmYOH2hNV85Ca+4AQWp8HHJCYR
	 J35M1KxHdtHwkJiElBkUGKncJ7dHnWO5AatC+oKae1zREhEv4klpREIXZECyyMQKPU2Am
	 ZDTxLIIJJIUEDbBL2qxeynEY/mGxHOQ4ANPN0yt3TqZaSfV/5YjCVTbHpelJaJvIHNDVu
	 qU17UqiQaO+grDGiHrTb5JxsK3NdCJh6vsUN0OEM3OVyY/loffSZectLUwxDCka0L6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="A/fIApG2";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9F2606A687
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 20:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9F2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=A/fIApG2
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483a66818edso5077fac.0
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 12:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797452600; x=1798057400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7WPO3LqwYTX60A5NRkQFf2AfsneyU6HDlKIyIGq1qU=;
        b=A/fIApG2W7inDt0PCDlMR9kq0WTF3uoeeBQPhpRKpHoNenXsWdOztEi6vlVNxRR9lI
         fcHaD+TBTkkPrapwf3C7fghoLA8W1vdm7WAbiro0bkioIk/tL3zyEx19zbcq5lM005O9
         NKHJHoLhgGpLxL4hjTpYTeq5KpnFS/3GvkD16ocoiDfSjEvpti4izwzC8a7RKXrBaVqW
         CpsyQmggYXmVMnCh7nMbqQZMlsJx+QJ3AkoEbI+wx6wz7physyGx3AeFliBAFknK7NGQ
         JvuWpqm3xWD7DdT9IrttvHcJU8lZyK1rtlypeCbf3NOXwXWQ3YIYh7ghzVKN8MVcOsyA
         M9gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452600; x=1798057400;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7WPO3LqwYTX60A5NRkQFf2AfsneyU6HDlKIyIGq1qU=;
        b=e12b69qWqboLWEJIa7YqVxnPmWoN3qcSYJkcyU7HpGYta867cODqxalwWBH7DMHzhG
         bjMlVt5rk2NYCkAD7vo/LDtu3x8xF9yZ7Z4axT0W4oO6w7+JtpEJSYcMKoKVGBWqCZGn
         eRR5iWINL49sOfrRVBJP1jl8/atp6nnTsioOniU/oRRDfgooQbb4TUxyD2zH5/yav+7C
         aS+r2qEp5+RR7cpRvXmoSgE71Bmj1dajCHEYOz8tWVT5wYqRLAnxnMYGHjjD/Is0vudW
         UYwHCJ9h++8JntrmcT8WYOzpHaxzhfqjncA/REdcc0YJmpliHKgF6nzkuDuE+Gewcy3n
         QRew==
X-Forwarded-Encrypted: i=1; AL+hErE0OQ22Pbnw1QA1ZOWlISkxplpdO/VQFu/MvE1qfq/2Fp43cJZuw4mXQflWZnUYOj+sGroJMMBBQWkq/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGa/mlGWXyb21XwsJjbyeUkZWZJm9qxycPLs+L+noHsc2NtE1vU
	HQfLzJeKQufwoND+qfondUzoYn4741I+twm5mK2HuBmju8uCQs1YbuQSRJZijxOFUhJVc7IWbMY
	Zn/vXOw4=
X-Gm-Gg: AZFdTZcw2LMBpM8c2N5m1lQs2eQD+yEHiHiIwBIXs7EsCSfotqgnHnLIMfNgoI2TAdR
	HWn7L4dDbLwQX97gqxqQdo1ZnfwM1Xw/ExaFdfIPs3F/Fa20vaBxgDPfkCH2Pc6pNmzLIyHaXGg
	6xVNdwV5DhNinnHFAXSBLu6iu5R2cGu3meGzM7C7JyT/qFJ5rnu9wWrbZ7BzwMltNzlih+zOzE3
	5CuJ+8GlvoZ1sN/wH2saomLf7AO7Cj60rnHKQPYCNAgrmm/1AmOlrmpUEHlo596W9NjH+WPh8hf
	UWQ8UUVSuom+tOgYMZhJWznA6uD7RgcgDek2UowupqozctTyVVlJlnUYmICoyP1Pntqb8bWk2NZ
	HSOZK98kLuXUjVLNloz1B7F1quZN88AFlIdKebhXl9nzFE5lGHLG2nZIeFSduDPvMZZtRcV1sQy
	BElSdt1aTkzeIeLjsYhyBeA/j51Uf9ylo2Fd1WlXN2cgBIP2ND16AWBFEhKhHbfsy0lxFjKBfco
	O2IJJbjNyhfsGtJmpus2YHHIZ6giNRX7rECe0OOPCMKAoRg82FSMZzP76ZMl/cMlfNinFmx0Ytm
	vUi2GuorEnYmbFsC+Vi9sPHE5gCK+mBzQ4OrAeSl52rTj8PeSX9SErvyFAQqBj45CsrF9C3p9iy
	wCXNi8qRiSs9KvQNIs9gLJY3Vk3X+B8gSsrmmJT5lB2u83mKXhkz0i+Hfn/9LyNfHu1rC
X-Received: by 2002:a05:6870:d108:b0:459:2c03:6302 with SMTP id 586e51a60fabf-509265595c0mr3252768fac.11.1797452600099;
        Wed, 16 Dec 2026 12:23:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb3186d6sm6087959fac.9.2026.12.16.12.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:23:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: colyli@fygo.io
Cc: linux-bcache@vger.kernel.org, linux-block@vger.kernel.org
In-Reply-To: <20261216052337.72729-1-colyli@fygo.io>
References: <20261216052337.72729-1-colyli@fygo.io>
Subject: Re: [PATCH 0/9] bcache fixes for Linux v7.5 (1st wave)
Message-Id: <179745259926.374878.4366238991673110602.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:23:19 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 13:23:28 +0800, colyli@fygo.io wrote:
> This is the first wave of bcache fixes for Linux v7.5. This patch set
> comes late because some of these fixes are posted quite close to the
> v7.5 merge window.
> 
> It seems people start to use LLM to analyze bcache code, there are much
> more patches posted out recently. After I review and test the new ones,
> I will submit to you the next wave of bcache fixes.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/9] bcache: fix out-of-bounds write in bch_data_verify()
      commit: 5d97c1299af9a4fa74cb12644aca7c7d26a457d0
[2/9] bcache: fix use-after-free when waiting for dirty-init threads
      commit: d860c412be77565e0d64d09716df35c7d254a1ad
[3/9] bcache: fix use-after-free when waiting for btree check threads
      commit: 9cbc48180492cd3e85ad86d1d9aef7b133dc874f
[4/9] bcache: move dirty-init state private to writeback.c
      commit: 9baf468103f8c8d22b086aa01177aa92fa323506
[5/9] bcache: skip cannibalize spinlock on recursive acquire
      commit: 92237f5a7012e1aa57519fa046612878cb8ac778
[6/9] bcache: hold invalidate_lock while reading the superblock folio
      commit: c65423e09a6a1ce9b075d005a5771277b5dd2177
[7/9] bcache: fix kernel-doc warning on CLOSURE_CALLBACK
      commit: 546f451621f373411c0d9c0a716836508a0cfdd4
[8/9] bcache: reserve a bucket generation for btree node freeing
      commit: c56680e43526ff1b35614550dc9f574bfd36c66f
[9/9] md: bcache: fix typo "idel" in comment
      commit: 8abf26b41484b40d02faae52b4b38d97e2632bf3

Best regards,
-- 
Jens Axboe



