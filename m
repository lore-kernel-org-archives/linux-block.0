Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297263;
	b=oGxt63cvHY9Z49MalW+s4T/7d3eB0V8OFc0ga8dF4oAPxz8C1OVB5TUb0Y/lPVWd+wxi
	 yBep1tqyxB+1NSzmR1Ga5H9TwSw238klfkjOApidF1U4GbRYQBZf6in5AuqKZJOZi09u1
	 cgWudH/hG8rbefHnczXehkVUw/9MH+JbLDgNeW48dp3Y8MhZfOS2yZUxz9i1L2sTAsADC
	 K8XuP4REKeiZUBJPNWLQ9bZgryiZDH2bnZbtrcjI4wsttzlsCw1XwEx1RdU9DBUxSQX/X
	 AGMtK45hYoim8kzy+b25QBonpt4V/BNl+rTVthk2ic4zke7QUnAp6+OuUgsnOJJ7+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=ILfKh36vF62yNPLrUSpEkudcOi3VcouCebXsH7Lwr9w=;
	b=tijR9lRFh5c+pRn1n+jmKSv1gF+76KTPaC9EVwKSyj/oR/krWXNyH7OYObxK39FAgOTE
	 xJhlAAkpqqMAVWzm9dOUh8Wl0VhA/Ls+om/lFB+twwWgxORMz6IZPz3W7O4jzKjsUwIUX
	 L/yMQ1buHoPAJhxGvDMHZ3At84eo8XNRisZfiOo6RtztyxSxA/3YEgFRFK7874hf1O+uX
	 NaqWnCREf1oZIZCy7BxLxZ+xuv5QJ4eFFbUNVUimIiDcFBNUGNZfClnD3AoKiYk5ubGlm
	 We/E76Mv/LXDUdRnMJbqJC54ZYGoVHw81yYkRGZvLOL2tiBG5QvsUHZG9mkbjm/zjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BGoHZZth;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B442606A31F
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 15:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B442606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BGoHZZth
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so6393899eec.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 07:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798297262; x=1798902062; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ILfKh36vF62yNPLrUSpEkudcOi3VcouCebXsH7Lwr9w=;
        b=BGoHZZthIZ0tvqEsXMLX9xFPwXY2BSPsNqwidrmAnQf4iDywi2f6mXG3ApQt7gb6kk
         t5bmv1qEQxlHF7II/p6LNnPnFEhODTdjmoVvnlwfoYrtCaidGXXU1k+XkEjM6opAqyXT
         J0x/vrbGzSyKNT2F6Iya/QpUHrXmT/Yf3S6MOIHrFNmhOKsxbyNpXym77qpdpdTFHhSB
         pBVU8jBs04bGtfm03QlToFoO43VI+paczZSuL4LqxgsSyYv5gZ5n4Q7G3Q49ryhJr8bi
         02HK5uIBhlths5hqUiiXdsVghA2QslNQNrAtNXD34iJAh4ZJQG8nsE5EcW7tK48v/4wi
         U50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297262; x=1798902062;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILfKh36vF62yNPLrUSpEkudcOi3VcouCebXsH7Lwr9w=;
        b=W1p+gMvuKi5uQIujSzDZIdRqz8CA1gl+evOVWSBZrwbIi2FQ89pbetRjV/WP6uahwl
         WYGW80kbfs8uzrPbzeP+OGA7mnCQIYHVCYJAalNsjIUH6blajbfXBDYmcAEAlUWEseK0
         lnuKG3X0eWnvPGSCJINu0DflNLTo3fXjPRVEP9o0ZcQVenIL4VaDy92vGCVtRYtlHviQ
         iYaa5Z9N+bkLYIbWqWlRZ87VWQGQgcTzrnNx/AUqo4m6JywiY1sLJdWAiLJbT3u9IMHF
         uvqV/CYdOUM+m6axhtH+RoOnF+tKo6UJutPmpqV+0kz0B147fF4RCfNt/se+XzevliNv
         76JQ==
X-Forwarded-Encrypted: i=1; AL+hErFq3jnWyXQqDHJtnZ0LITBmaXIaMN9pfmCLS3TmnIeXfxWe8ju/7GOUbtWpB5f0tSvS7oFWmNPQfpIJFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFP0gOQWMRioyiG2zcaOOr7tQSPoRnfMO5q3XQIL4md9RhPZpHL
	+RX9gVuaUA63YPFiKASaRSst6M8S4H3dbbNcni9qeRm48u/+hsD6SlWmAkvkE2vs1kg=
X-Gm-Gg: AZFdTZdnw329nlhoxOfZfwxp1629HpSHVFmJ3QZy8HY7F174SAfMc0kW7DQbE668Gtr
	yhoeThiV1kMm4IzS/AjF3A8ohH5HBTvxQ6jKXtZJYcpCe116BS3CVxYqKH+KpA9AfwetZdSalvV
	bhKCtARozAskCrFnJWkRDj3kHpdcEv1PJ5GvD5eT2QhwhZBDLmd/vylkNmkhJ2YmO0a8dDyPROq
	zAzSbVg6HOyNtn2OQz7JHjxZZKyzseXXg1mQTx1jyHiJLtd3TMQ7k52YYKLCQySe7/2HiBCF3Zo
	79OEIaHO6ls6DSF4g1cGGq6OcvMK98c71EcE5AomQa2STdn1Z9Q4gJUhfzpD4EHf7+5QCdBkR/u
	F7ZF1MChkuAu3eTqz4aNhpM8236wXw9056KI6uwhuuQFeLopzcd43FiQ/hWKurzTdim9uIB63py
	ySrmB8nLiEQMf+1GvGzca2AiRlEJsmQgJLTLU+ZNHex1+EpjcaSgzbufLVoL5hBxCQQ8aSvescr
	qHXkhiveF8tE7etCS2RNT7RowEG0fuGsU1gzuVJ8+vlt6gR/Mt0PRwerlaZTdb9XQYuQGzkuqOo
	Y18Hulgbqd14dyYaB6CT4a2GFc0LJHRINDHuzzl53evFsrM+pcyL8cCmyha+ohlkVx2PGPdI9oO
	F6OxIiBE2yVT4v/pvbx2/8QQkPqINqcRVpaMyv+4BW1Gg9JfRj2xA65YmFLF/6nrPzu3KejOcEm
	oI6Te17E7qWHTCgw20YQ==
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr22508937eec.27.1798297262108;
        Sat, 26 Dec 2026 07:01:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm25106978eec.2.2026.12.26.07.01.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 07:01:01 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------vbbm0HoF6MqTe50TfoPDU9IH"
Message-ID: <01cdb6c4-026c-45ad-a1af-ef882cf92167@kernel.dk>
Date: Sat, 26 Dec 2026 08:01:00 -0700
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
Subject: Re: [PATCH] badblocks: assign rounded sector bounds in set, clear,
 and check
To: congnt264@gmail.com
Cc: yukuai3@huawei.com, colyli@kernel.org, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261226134850.905415-1-congnt264@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261226134850.905415-1-congnt264@gmail.com>

This is a multi-part message in MIME format.
--------------vbbm0HoF6MqTe50TfoPDU9IH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied to axboe/block-7.5 (ed11d728cf3c). block/ builds clean.
Verdict: has issues. The rounding itself is right, but with
shift > 0 the table is still in the wrong unit for its readers.

[PATCH 1/1] badblocks: assign rounded sector bounds in set, clear,
and check

> _badblocks_set(), _badblocks_clear(), and badblocks_check() call
> rounddown() and roundup() as standalone statements without assigning
> their return values, so sector alignment when bb->shift > 0 is a no-op.

True, and the three Fixes: tags point at the right commits (all
v6.7-rc1). But before that rewrite the code converted to blocks
(s >>= bb->shift ...), it did not align sectors. The readers of the
table still expect blocks: badblocks_show() prints
BB_OFFSET << shift and BB_LEN << shift, md's super_1_sync() writes
the entries to the bad block log unscaled, and super_1_load() shifts
them up by sb->bblog_shift when it reads them back.

> -		rounddown(s, 1 << bb->shift);
> -		roundup(next, 1 << bb->shift);
> +		s = round_down(s, 1ULL << bb->shift);
> +		next = round_up(next, 1ULL << bb->shift);
>  		sectors = next - s;

The table now holds aligned sectors, and the readers shift them
again. Reproduced with a test module (attach/bbtest.c, shift = 3,
badblocks_set(bb, 1000, 4, 1)) in a VM, base against patched:

  base:     table offset=1000 len=4   show "8000 32"
  patched:  table offset=1000 len=8   show "8000 64"

Full output is in results/bbtest-base.txt and
results/bbtest-patched.txt. An md v1.x array would write 1000/8 to
its log and load it back as sector 8000, 64 sectors. I did not run
that through md itself (no mdadm here, RAID1 not in the config), so
the md part is from reading super_1_sync()/super_1_load(): not
reproduced.

So the mismatch exists since v6.7 and the patch neither causes nor
fixes it. It fixes the rounding only, and the commit message reads
as if shift > 0 works afterwards. I'd ask for a v2 that makes set,
clear, check, show and the md log agree on one unit.

> +		s = round_up(s, 1ULL << bb->shift);
> +		target = round_down(target, 1ULL << bb->shift);
> +		if (target <= s)
> +			return true;
>  		sectors = target - s;

The early return is needed and correct (without it target - s
wraps). The effect for md with shift > 0 is a behaviour change: a
set now marks the whole block, and a clear smaller than a block is
a no-op that returns true (clear(1001, 2) in the test). That matches
the comment in the code, but the commit message doesn't mention it
and gives no sign of a test with shift > 0.

The switch from rounddown()/roundup() to round_down()/round_up()
with 1ULL is fine, the value is always a power of two.

Only md can set shift > 0, from sb->bblog_shift of a superblock that
already has MD_FEATURE_BAD_BLOCKS. null_blk and nvdimm always use 0.
I couldn't check here which shift mdadm writes.

Do you want this as is, as an improvement on its own, or a respin
that settles the unit? I wrote patch-1.md for the second.

Placement: block-7.5 is fine once it is right. It is an old bug
(v6.7), reachable only with a nonzero md bblog_shift, so low
severity and no hurry.

-- 
Jens Axboe

--------------vbbm0HoF6MqTe50TfoPDU9IH
Content-Type: text/x-csrc; charset=UTF-8; name="bbtest.c"
Content-Disposition: attachment; filename="bbtest.c"
Content-Transfer-Encoding: base64

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAKLyogYmFkYmxvY2tzIHdpdGgg
c2hpZnQgPiAwOiB3aGF0IGxhbmRzIGluIHRoZSB0YWJsZSwgYW5kIHdoYXQgcmVhZGVycyBz
ZWUgKi8KI2luY2x1ZGUgPGxpbnV4L21vZHVsZS5oPgojaW5jbHVkZSA8bGludXgvYmFkYmxv
Y2tzLmg+CiNpbmNsdWRlIDxsaW51eC9zbGFiLmg+CgpzdGF0aWMgaW50IHNoaWZ0ID0gMzsK
bW9kdWxlX3BhcmFtKHNoaWZ0LCBpbnQsIDA0NDQpOwoKc3RhdGljIHZvaWQgZHVtcChzdHJ1
Y3QgYmFkYmxvY2tzICpiYiwgY29uc3QgY2hhciAqd2hhdCkKewoJY2hhciAqYnVmID0ga3ph
bGxvYyhQQUdFX1NJWkUsIEdGUF9LRVJORUwpOwoJaW50IGk7CgoJcHJfaW5mbygiYmJ0ZXN0
OiAtLSAlczogY291bnQ9JWRcbiIsIHdoYXQsIGJiLT5jb3VudCk7Cglmb3IgKGkgPSAwOyBp
IDwgYmItPmNvdW50OyBpKyspCgkJcHJfaW5mbygiYmJ0ZXN0OiAgIHRhYmxlWyVkXSBvZmZz
ZXQ9JWxsdSBsZW49JXUgKG1kIHJlbG9hZDogc2VjdG9yPSVsbHUgY291bnQ9JXUpXG4iLAoJ
CQlpLCAodTY0KUJCX09GRlNFVChiYi0+cGFnZVtpXSksICh1bnNpZ25lZClCQl9MRU4oYmIt
PnBhZ2VbaV0pLAoJCQkodTY0KUJCX09GRlNFVChiYi0+cGFnZVtpXSkgPDwgYmItPnNoaWZ0
LAoJCQkodW5zaWduZWQpQkJfTEVOKGJiLT5wYWdlW2ldKSA8PCBiYi0+c2hpZnQpOwoJaWYg
KGJ1ZikgewoJCXNzaXplX3QgbiA9IGJhZGJsb2Nrc19zaG93KGJiLCBidWYsIDApOwoJCWNo
YXIgKm5sOwoKCQlidWZbbl0gPSAwOwoJCXdoaWxlICgobmwgPSBzdHJjaHIoYnVmLCAnXG4n
KSkpCgkJCSpubCA9ICc7JzsKCQlwcl9pbmZvKCJiYnRlc3Q6ICAgYmFkYmxvY2tzX3Nob3c6
ICVzXG4iLCBidWYpOwoJCWtmcmVlKGJ1Zik7Cgl9Cn0KCnN0YXRpYyB2b2lkIGNoZWNrKHN0
cnVjdCBiYWRibG9ja3MgKmJiLCBzZWN0b3JfdCBzLCBzZWN0b3JfdCBuKQp7CglzZWN0b3Jf
dCBmaXJzdCA9IDAsIGxlbiA9IDA7CglpbnQgcnYgPSBiYWRibG9ja3NfY2hlY2soYmIsIHMs
IG4sICZmaXJzdCwgJmxlbik7CgoJcHJfaW5mbygiYmJ0ZXN0OiAgIGNoZWNrKCVsbHUsICVs
bHUpID0gJWQgZmlyc3RfYmFkPSVsbHUgYmFkX3NlY3RvcnM9JWxsdVxuIiwKCQkodTY0KXMs
ICh1NjQpbiwgcnYsICh1NjQpZmlyc3QsICh1NjQpbGVuKTsKfQoKc3RhdGljIGludCBfX2lu
aXQgYmJ0ZXN0X2luaXQodm9pZCkKewoJc3RydWN0IGJhZGJsb2NrcyBiYiA9IHsgfTsKCWJv
b2wgb2s7CgoJaWYgKGJhZGJsb2Nrc19pbml0KCZiYiwgMSkpCgkJcmV0dXJuIC1FTk9NRU07
CgliYi5zaGlmdCA9IHNoaWZ0OwoJcHJfaW5mbygiYmJ0ZXN0OiBzaGlmdD0lZCAoYmxvY2sg
PSAlZCBzZWN0b3JzKVxuIiwgc2hpZnQsIDEgPDwgc2hpZnQpOwoKCW9rID0gYmFkYmxvY2tz
X3NldCgmYmIsIDEwMDAsIDQsIDEpOwoJcHJfaW5mbygiYmJ0ZXN0OiBzZXQoMTAwMCwgNCkg
PSAlZFxuIiwgb2spOwoJZHVtcCgmYmIsICJhZnRlciBzZXQoMTAwMCwgNCkiKTsKCWNoZWNr
KCZiYiwgMTAwMCwgNCk7CgljaGVjaygmYmIsIDEwMDQsIDQpOwoJY2hlY2soJmJiLCA5OTIs
IDgpOwoKCW9rID0gYmFkYmxvY2tzX2NsZWFyKCZiYiwgMTAwMSwgMik7Cglwcl9pbmZvKCJi
YnRlc3Q6IGNsZWFyKDEwMDEsIDIpID0gJWRcbiIsIG9rKTsKCWR1bXAoJmJiLCAiYWZ0ZXIg
Y2xlYXIoMTAwMSwgMikiKTsKCW9rID0gYmFkYmxvY2tzX2NsZWFyKCZiYiwgMTAwMCwgOCk7
Cglwcl9pbmZvKCJiYnRlc3Q6IGNsZWFyKDEwMDAsIDgpID0gJWRcbiIsIG9rKTsKCWR1bXAo
JmJiLCAiYWZ0ZXIgY2xlYXIoMTAwMCwgOCkiKTsKCgliYWRibG9ja3NfZXhpdCgmYmIpOwoJ
cmV0dXJuIC1FQUdBSU47Cn0KbW9kdWxlX2luaXQoYmJ0ZXN0X2luaXQpOwpNT0RVTEVfTElD
RU5TRSgiR1BMIik7Ck1PRFVMRV9ERVNDUklQVElPTigiYmFkYmxvY2tzIHNoaWZ0IHRlc3Qi
KTsKCg==
--------------vbbm0HoF6MqTe50TfoPDU9IH
Content-Type: text/plain; charset=UTF-8; name="bbtest-base.txt"
Content-Disposition: attachment; filename="bbtest-base.txt"
Content-Transfer-Encoding: base64

WyAgICAzLjIyODgyMF0gYmJ0ZXN0OiBsb2FkaW5nIG91dC1vZi10cmVlIG1vZHVsZSB0YWlu
dHMga2VybmVsLgpbICAgIDMuMjMwNjAzXSBiYnRlc3Q6IHNoaWZ0PTMgKGJsb2NrID0gOCBz
ZWN0b3JzKQpbICAgIDMuMjMwNjc2XSBiYnRlc3Q6IHNldCgxMDAwLCA0KSA9IDEKWyAgICAz
LjIzMDczMV0gYmJ0ZXN0OiAtLSBhZnRlciBzZXQoMTAwMCwgNCk6IGNvdW50PTEKWyAgICAz
LjIzMDczM10gYmJ0ZXN0OiAgIHRhYmxlWzBdIG9mZnNldD0xMDAwIGxlbj00IChtZCByZWxv
YWQ6IHNlY3Rvcj04MDAwIGNvdW50PTMyKQpbICAgIDMuMjMwNzQzXSBiYnRlc3Q6ICAgYmFk
YmxvY2tzX3Nob3c6IDgwMDAgMzI7ClsgICAgMy4yMzA3NTJdIGJidGVzdDogICBjaGVjaygx
MDAwLCA0KSA9IDEgZmlyc3RfYmFkPTEwMDAgYmFkX3NlY3RvcnM9NApbICAgIDMuMjMwNzU1
XSBiYnRlc3Q6ICAgY2hlY2soMTAwNCwgNCkgPSAwIGZpcnN0X2JhZD0wIGJhZF9zZWN0b3Jz
PTAKWyAgICAzLjIzMDc1Nl0gYmJ0ZXN0OiAgIGNoZWNrKDk5MiwgOCkgPSAwIGZpcnN0X2Jh
ZD0wIGJhZF9zZWN0b3JzPTAKWyAgICAzLjIzMDc1OV0gYmJ0ZXN0OiBjbGVhcigxMDAxLCAy
KSA9IDEKWyAgICAzLjIzMDc2MV0gYmJ0ZXN0OiAtLSBhZnRlciBjbGVhcigxMDAxLCAyKTog
Y291bnQ9MgpbICAgIDMuMjMwNzYzXSBiYnRlc3Q6ICAgdGFibGVbMF0gb2Zmc2V0PTEwMDAg
bGVuPTEgKG1kIHJlbG9hZDogc2VjdG9yPTgwMDAgY291bnQ9OCkKWyAgICAzLjIzMDc2NV0g
YmJ0ZXN0OiAgIHRhYmxlWzFdIG9mZnNldD0xMDAzIGxlbj0xIChtZCByZWxvYWQ6IHNlY3Rv
cj04MDI0IGNvdW50PTgpClsgICAgMy4yMzA3NjhdIGJidGVzdDogICBiYWRibG9ja3Nfc2hv
dzogODAwMCA4OzgwMjQgODsKWyAgICAzLjIzMDc3MF0gYmJ0ZXN0OiBjbGVhcigxMDAwLCA4
KSA9IDEKWyAgICAzLjIzMDc3M10gYmJ0ZXN0OiAtLSBhZnRlciBjbGVhcigxMDAwLCA4KTog
Y291bnQ9MApbICAgIDMuMjMwNzc5XSBiYnRlc3Q6ICAgYmFkYmxvY2tzX3Nob3c6IAoK
--------------vbbm0HoF6MqTe50TfoPDU9IH
Content-Type: text/plain; charset=UTF-8; name="bbtest-patched.txt"
Content-Disposition: attachment; filename="bbtest-patched.txt"
Content-Transfer-Encoding: base64

WyAgICAzLjI1NjI0N10gYmJ0ZXN0OiBsb2FkaW5nIG91dC1vZi10cmVlIG1vZHVsZSB0YWlu
dHMga2VybmVsLgpbICAgIDMuMjU5MDgzXSBiYnRlc3Q6IHNoaWZ0PTMgKGJsb2NrID0gOCBz
ZWN0b3JzKQpbICAgIDMuMjU5NDg4XSBiYnRlc3Q6IHNldCgxMDAwLCA0KSA9IDEKWyAgICAz
LjI1OTUwNV0gYmJ0ZXN0OiAtLSBhZnRlciBzZXQoMTAwMCwgNCk6IGNvdW50PTEKWyAgICAz
LjI1OTUwN10gYmJ0ZXN0OiAgIHRhYmxlWzBdIG9mZnNldD0xMDAwIGxlbj04IChtZCByZWxv
YWQ6IHNlY3Rvcj04MDAwIGNvdW50PTY0KQpbICAgIDMuMjU5NTMwXSBiYnRlc3Q6ICAgYmFk
YmxvY2tzX3Nob3c6IDgwMDAgNjQ7ClsgICAgMy4yNTk1MzNdIGJidGVzdDogICBjaGVjaygx
MDAwLCA0KSA9IDEgZmlyc3RfYmFkPTEwMDAgYmFkX3NlY3RvcnM9OApbICAgIDMuMjU5NTM2
XSBiYnRlc3Q6ICAgY2hlY2soMTAwNCwgNCkgPSAxIGZpcnN0X2JhZD0xMDAwIGJhZF9zZWN0
b3JzPTgKWyAgICAzLjI1OTUzOF0gYmJ0ZXN0OiAgIGNoZWNrKDk5MiwgOCkgPSAwIGZpcnN0
X2JhZD0wIGJhZF9zZWN0b3JzPTAKWyAgICAzLjI1OTU0MF0gYmJ0ZXN0OiBjbGVhcigxMDAx
LCAyKSA9IDEKWyAgICAzLjI1OTU0Ml0gYmJ0ZXN0OiAtLSBhZnRlciBjbGVhcigxMDAxLCAy
KTogY291bnQ9MQpbICAgIDMuMjU5NTQzXSBiYnRlc3Q6ICAgdGFibGVbMF0gb2Zmc2V0PTEw
MDAgbGVuPTggKG1kIHJlbG9hZDogc2VjdG9yPTgwMDAgY291bnQ9NjQpClsgICAgMy4yNTk1
NDZdIGJidGVzdDogICBiYWRibG9ja3Nfc2hvdzogODAwMCA2NDsKWyAgICAzLjI1OTU0OF0g
YmJ0ZXN0OiBjbGVhcigxMDAwLCA4KSA9IDEKWyAgICAzLjI1OTU1MF0gYmJ0ZXN0OiAtLSBh
ZnRlciBjbGVhcigxMDAwLCA4KTogY291bnQ9MApbICAgIDMuMjU5NTYxXSBiYnRlc3Q6ICAg
YmFkYmxvY2tzX3Nob3c6IAoK

--------------vbbm0HoF6MqTe50TfoPDU9IH--
