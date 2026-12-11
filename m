Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024006;
	b=0dU6arG1MsNXDT7uX4CYUzRxzKEbuJaQ/N5VXLKDRJ0YS5m3xxxQVqv4b0Y+BCNTgALc
	 MEWfnV2HUW/pfjD7UmDoh7fM9Bamm24t4HiIMihiCsyAhCSRnTOIseYRwEgP2nH/C/PIT
	 2vV9sVtLm1peTsMZakwN3MoYrdVRFKSWuutYf1ndJPRTJCKeBJ65VkyrzFHVM9zD5enOw
	 8ltI3pNCy6lBxPlPXQGhWKA1YigT38BH9uvPj37UXu8VIbl7svp0UIrLOFQOg3i+HZ2hR
	 qcxwOpKmmR8PQQgTAjF57i1z0VnV9kvkxCmIEKIXagLSNnyhAd/xOuoC0yzg2aSX9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WM71g66LSn+eBuf5eLgrJM0KGNedQ/2trxP4ao38s00=;
	b=utucCKgJTLKaWUZn2pdwIojA7YTCbibrXQQ6BfeZCBCu58O2O4E3SkvDYqB4wV5i641X
	 Ttzdt0PNrpdDvaKxnYWZYtEVv5qmhgJpjo7HsrBTxYVKNWC/RbceYSLtORMErzmS6H9fK
	 b2Y34lkvDBdkYteAaICwA4vb1KMDiYHsbVTJ7y8fSfIwB9MDaVnIunz2z8UAaalyXaJXL
	 +zgvDNbfskxfo7E09k33GvADpA3xi9n1B5YL9eKLbOXKKsgwiI1eNwFZvuoWNYXeE7B5R
	 T310kmGm2yzE5q70gMMAtO97JgGugTOgu0qyFfvPa2iQOyh3hX3efWlrZ439yLBNLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OZM5rpFC;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1698606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 21:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1698606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OZM5rpFC
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so2041179eec.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 13:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797024005; x=1797628805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WM71g66LSn+eBuf5eLgrJM0KGNedQ/2trxP4ao38s00=;
        b=OZM5rpFCr3ILzNZ1FAgWPcINpTiZEbbDM3mOjWODrB5338uZKRqTZdmeWlSpTLMIb3
         brELmFvyma06tf74CMCPaEqwS94z8ksMJXL0eGWdoLibuT0lKB3LlJyV4pFJZq8gRULD
         w7boSIaFKHX63U5V9vH/szUMFo6l+qXcInXdJWGTMiGelsoC59JeQFnKSbRu/+sAWMJE
         Rh5fjrgMZGecYqBCRKHOzHFrfaaTgSF2aUVxBAqgkDRTOF4NipOGTGDBFKqQXjfFKi1y
         ll4hZGZHxwDo6jQMTgVRr+7tDMVzcB2xPU6IwUfzMgTF8eKlDcXmJXZt0qbh21NStI4O
         nFFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024005; x=1797628805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WM71g66LSn+eBuf5eLgrJM0KGNedQ/2trxP4ao38s00=;
        b=NGgbSegDb/ya4k/YS3dXvEwDbpyIblhIDtWkvMRT3umXwdYZxhZouiVCYJrdzilhHk
         2ifmWlhGW5DSmwVLoa/qpgvweFp6fdC/lS0d2QDiBjtM66gJuJoPXcV5bf8Src+ptwvf
         SLPNTVsxS1AlWZ3PMTBA6BLhTOaAFksg23Dk3BpC5N9o9lqUy/VlvQNjYPjskolhMM8t
         W9y9Nc+veu/skUWcIO14WJV45BsFBTzlQghHVkrfDA2f9YKAldjdkT+7Wob1dMC5ndLI
         huZhxEDOIzZ5dVyu2UxSk8lcHZMx3lN73YhiXW/K6rrvrcdTdH5/ID8TWqYmiwxIW/hg
         pgow==
X-Gm-Message-State: AB4q+uES2Jh7f0TwkOvV+JBteMd8WiKDUEwQ5bULqkISU3JcTlDi1cse
	NA2jq+Is4rvEAmcJmv3XjxywbXIpfnoialb2bq40h4/CtatPgOAi77JKxpBcXcKg5rc=
X-Gm-Gg: AZFdTZdxdLqvKohJ2d4jfVs9TWN4+pZxAEsdyTZ5HHLMnjofersXAmieHExMDGj906S
	oBqyZ7CLd3DIaI4lDj5pKCNOBZ885Sa+ytCCCEFTW04sYj0TXzkr8RwjfQ7lxZouSIMYC5kB9zk
	UuWlDlLv576CjKXF706n0mVMLsJP5luFlaAdAi70YLShOmOg0NdZUFssvj8ovzXVcDZLEMo91tY
	D+ihTNbqSl3agVzEWep1cW0C0+OdqK5vibKb9qBX1LT8SlC1EKbkA06flJw6KFmXspGty/i1ILc
	rrN+6WoWMxJCqlxxqartGA43lWmDKl1+HVgVS7i+/OtXKsfxTIZPlXNl0KsY407rtUC44EpYEF5
	/SoVIcU89ai9o+LfSD65jZIYbaTrp3BEqoUl5neSpub0U8GdQMprRXOVNATpRn/HU8MUJFFk9ca
	0Bf4Mbih6vhwLo4vS9kklx9tTIiOpukCNVLsXH8oPXTNqJFFyKCIZ2D8RC0JmW2thaj5ijmHb5S
	K9fHQ7wfNyALaKcsyBYbom7n9jvkRQ42m18hsncJrShfJgJLOUh18h3SkO/bSbxgZWhHM9t9X5O
	Wx+EQCUk49xPKvR3PCqSTlae6qy+rFARneWMuDnmYEuOZX6qar+cmVy3DwsPn2CM+TbAyiQP6Qq
	AiUQ/0qAJL68+Xwv9tI1vVj3ivFTOFQbl3Fh7OM6ZwStEYkmO
X-Received: by 2002:a05:7301:4342:b0:387:5482:9e1d with SMTP id 5a478bee46e88-389e36a341cmr3734520eec.36.1797024004649;
        Fri, 11 Dec 2026 13:20:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3917d94sm1083107eec.14.2026.12.11.13.20.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:20:03 -0800 (PST)
Message-ID: <6b7edf2f-215e-4090-9ece-0b6eb5c28d76@kernel.dk>
Date: Fri, 11 Dec 2026 14:20:02 -0700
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
Subject: Re: [PATCH v3 0/4] block: remove RCU protection and add context
 annotation
To: Nilay Shroff <nilay@linux.ibm.com>, bvanassche@acm.org, hch@lst.de,
 kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261208072646.3132859-6-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 12:26 AM, Nilay Shroff wrote:
> Hi,
> 
> This series removes RCU protection for set->tag_list, as access to
> the list is now serialized using set->quiesce_lock. Both list
> traversal and modification are protected by the appropriate locks,
> making RCU protection unnecessary.
> 
> The series also removes the unused blk_mq_free_sched_res_batch()
> function and its declaration.
> 
> Third patch in the series adds context annotations to struct
> blk_mq_tag_set and relevant functions to document the locking
> requirements for set->tag_list and set->quiesce_depth. 
> 
> And the last patch then address locking requirements for the
> set->update_nr_hwq_lock.

Doesn't apply to for-7.5/block, please respin.

-- 
Jens Axboe
