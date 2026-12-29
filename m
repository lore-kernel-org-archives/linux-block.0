Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585761;
	b=Fe1l+IdO8adiJt2uWWyLRoBs6OFTE9Rh+FNi9Plit/RhsnaY4Tj9ZUJ+NK+ng62fVuFr
	 4EvhV8vxVh71xWdlmtAblgyhS/YKbcOn84K1cILEomAKGSP7EKkn7BtV6xwPlMfWJd8ie
	 O5S0SJkG8UE+hJWHe+sMpAaq4wLKtNZq8EUBZV5I7dXJV5UZwvc3TyeBqCaBI/tv0B9aL
	 ZLiCNXo7cEF33QAp+vrlYW9F1lEtwulRYz5sEWXrLHPDTV6oHQnxgB6H+VIZ7l2GxqQ8X
	 U2WD3MkJTOmduM8Xr/miEhlATNYuIOBhKXapRX9B0gsGaDFEa6xy+3z5SFMK/WiOJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585761;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jyahQMjyJXn8NLYZ/ZstLXfyAjsgyf4Gxrm4lYw2pCU=;
	b=hiv77eOi8euAHUlZqW6EKkQCmrGv5TfQYXzpfvfq0a/ogao4PSS1laM5vA6PP5D6FdNX
	 XN3wYdQ+YfJYouB6/Ykd0TmfP0i3YV3+uQfVzUQJZaC+J6/x4LyrFJz/F/wAzqudt5X0G
	 kBKFoGrbx1cxTNiPp8k+t7HtLSfFhOjQRwamgOVx0Lul+Y5Af7U8k2Xfz5rJwISBknqVS
	 CcxQu1/9lh1LD48xfGRlOyYUZ4XMq5U8G/iHoTtTtKCzNhfD2opXMrf9tZk5XK7ExW7wB
	 ADJPoQX+3Ve5VJljjd/q3O3I53gfmpF5tqQmVf1WRAuZT+nxxDfXBwnuaAxVpW658iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732E4606A682
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 23:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732E4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2328544a12.3
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 15:09:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585761; x=1799190561;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jyahQMjyJXn8NLYZ/ZstLXfyAjsgyf4Gxrm4lYw2pCU=;
        b=oHqHzmmk9ovh/piuE5U+JXV2qOl4/FE248JUxeyWD3NJbNLfAKsLS02ynZ2+Q4gzP6
         TVI73myMVdvfDkGeteauBcFEPME+3Qsz2oA2ErHtRinbBzvlmRjGhbDsESAqRZ2Jekai
         RKDipKviS+lEG9A3YoXkNVifl0L7dbbLuoqethUgmkBqrp/q2ts0bVEEM6i5BwOPyZao
         nsWTnlm23kaqeRkufRWvardpKN4dby4GN+My1tr19ixH6emNinhfeCwaSYQADJSKtisi
         FbpCgJY0laaqQX3igfQTVUCrUG3lr8ShO75R0Xm+tzxKtLLjU8tHnbS6BKIr8+tUOk5+
         5l2Q==
X-Forwarded-Encrypted: i=1; AL+hErFSkh8MtY0n2xk1iKCPMK4I43coS9bpkyCsJ+WwXKXvyHr1/AjuRuP9svTa1dPM1JBO+6gVeyMrK6rBNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEW2BcweqPnZgGH9Nyzcn1xMVH9wCSJk2gWVzEimj8Qs5Qg2sXE
	YzShy39MFd/0VrKmWD/sGCfGMIOckyYG8alx39IPAzHfEPbnDJx8/4R3
X-Gm-Gg: AZFdTZc1LglUdxQCdWtG49A1OhR51wAHG5WTjt2AP4eTWe9D+ZJj9bIYbn6r0YtTgHd
	6uI1DMocCOeU3zJXkYSgK4zR1cuf8hLDAH9dOKlLk+23qccJebKgxhAE60xVCSlDQbTpXfBtcof
	OsoiB8aUlYQRUr8DKx1tEhEjVBPRPXygu3cUiB5txU/yttFpi+vO52/JdC2/kEFJxIEl+RBEmcT
	giVW4GPZmIPtJCo1V++y+TI63JZoaUyHA8NEesg2QAwcvpRcokhCfurlOI4Ag1y5kqg9hxGOrry
	J8muQsFJnFmcNxzkN0gNurep03HzSxyWQFHgh3+X9JCPo6WeEGlzPX6dqqyqTF9VrI0dxCOzSLF
	maFkY911m55RzH/ZUGkgyV+C45ND/4qlSxhievG6fzJAVhf8fYUTd9DSEjCzaE/OetTHu2FQ4O3
	6iH/OxdH1tmCso++6G/SpgPUIwh1EAwqVrIop5MNXdvd9iVA37GtIvf5AF2GWizmHR/SSjC8NvL
	kGbsI7QEaHoNTmNklWYW7g/ECudAUzMZ8/jggiTLI/DvmfFhFsK9PbItVAIskevzCH42c13vCz+
	xhdh1qx9mBNJ
X-Received: by 2002:a05:6a21:4ea3:b0:3f9:6c37:4b3b with SMTP id adf61e73a8af0-430ddd08a3emr22480262637.41.1798585760718;
        Tue, 29 Dec 2026 15:09:20 -0800 (PST)
Received: from [127.0.0.1] ([187.15.101.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm13223826a12.25.2026.12.29.15.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:09:20 -0800 (PST)
Date: Tue, 29 Dec 2026 15:09:20 -0800 (PST)
From: Hoa X. Nguyen <nxhoa96@gmail.com>
To: axboe@kernel.dk
Cc: phil@philpotter.co.uk, jay@artiphishell.com, linux-block@vger.kernel.org
Subject: Re: [PATCH 1/1] cdrom: Validate MODE SENSE lengths in cdrom_mrw_set_lba_space()
In-Reply-To: <b80b560b-d5a9-4a24-939a-6f5e4b8800d2@kernel.dk>
References: <20261229195717.1077-1-phil@philpotter.co.uk> <20261229195717.1077-2-phil@philpotter.co.uk> <fc0049b9-1ec8-4856-82db-03629bc9850f@kernel.dk> <20261229224347.82738-1-nxhoa96@gmail.com> <b80b560b-d5a9-4a24-939a-6f5e4b8800d2@kernel.dk>
Message-ID: <20261229230908.82738-1-nxhoa96@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jens,

The measurements behind it were actually real, but you are right
that they do not belong in a commit message. I also claimed more
than my own hardware test showed.

English is not my first language and I had an LLM write that prose,
but the overstatement is mine.

I can resend with the commit message cut to 2-3 lines if you want it.

Thanks,
Hoa

