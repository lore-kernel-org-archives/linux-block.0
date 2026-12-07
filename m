Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630124;
	b=bRVssMY7/K++e7cfpxS5yhsbI5zeuxdnMvnOFFNBg3K6iPHTHbowxroxhf0kJV/850TO
	 d/A5JTC3CkYClX8mrW6FVZlay6+NRcnW5Vsw0S7tdI2j+j6nWSGUT+URYIkpfn6fCP2g+
	 /XHzwS1Cb+G7h09Y9kB0MfZgl3Wrb7pdORXA2sdLNx+/JqQwhEz7qH+o/MFf5ms7bCqtQ
	 G/fcswqpaj6gS1Aq3yl1oHaQdoxVC4i+lJusOMdO3Ko2nUd2A1D9sqsuMyWlDHHNoqnho
	 USuOQyHBrnijn1gWabnA56LbUZPJzcc08dEM97j/GnwzLEIaoc20tvuI/jDdtJ4igAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630124;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=YeUyTh0PP74hUblWeRGUJz+E5sbLxGrcpHIJY/BpEYQ=;
	b=qNiucuTR0mYHGNjB1z/UqR2KOts2BRjFBwuE3eObdr5VJ11k4FPYO86w1hPlQ+H7xCAt
	 N9Chzy0e0wvwtcChhxVnLAIpYYQbEcYevRFjqSHP2s9b7n7aWcnh1F0+HQomD4melTU4G
	 7mNvVkhq+b2pByzbqJTdsfUtXQV6cPqQV4u0j9vIs2RTxirqTqcdhvEdaSfzaodSXcflD
	 YEY9xYd9PFh0Oly90EXdX96DslHt3KyVZf/1+6epSq0Q+Tfxu5ezH8tgk0+YI0yndlZiz
	 YIVCOHHSWzXtJZJA/dtpms7byImwbVORwJwHOlE2gJI2OlVqq1saWkD2dTVzxQ/hnaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KxDCUMVq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKMIiSMS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qca4Za31;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rBx6uxJK;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76534606A332
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 07:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76534606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KxDCUMVq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKMIiSMS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qca4Za31;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rBx6uxJK
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8834F3432A;
	Mon,  7 Dec 2026 07:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796630121; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YeUyTh0PP74hUblWeRGUJz+E5sbLxGrcpHIJY/BpEYQ=;
	b=KxDCUMVq1XHsXKSwt3T8UP72ULpQmcwRHlo1/xy86f+0t6Cb0ho7Eu9+GB1dFIBHqKjzCz
	GbLzlOaPHpWCiPVvvBw/vKdIbTs6BwkwptJR+s1PlP8TghzbbhdRyBPqvTLVV4EuNyJMKP
	wgLeet0xoh/cNXcLgjr99NlP4LCb+ro=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796630121;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YeUyTh0PP74hUblWeRGUJz+E5sbLxGrcpHIJY/BpEYQ=;
	b=AKMIiSMSQN5Pj02OwSi+gkpR1tmqnyOLSBjvFbY4giQ2tNQXd9ed6iJgbIogjckWCBWSCk
	3ZVT8vKClE9NUnDg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796630120; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YeUyTh0PP74hUblWeRGUJz+E5sbLxGrcpHIJY/BpEYQ=;
	b=qca4Za31Mulp59vrLCdkPOxgT3qFLGu/mZbB8lnOJNZyO1J/3TtVhvPcwe1aXtIkRVze+Q
	yjGtDfo1uwVu2QpYOrAYVRegmWOA3cUQaHPzR/aQDWOUoFul1KC0/karvVclADFMYoVr9Y
	VS/HEj/ghXzRmjKSLoRT71P///r9jLE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796630120;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YeUyTh0PP74hUblWeRGUJz+E5sbLxGrcpHIJY/BpEYQ=;
	b=rBx6uxJKFE3MbprZxJeon0K0VJw45PDL02MaQd4q9K5G/yClN3ZcrdnLmNlwUZ94u9XnWR
	diaWmBHbWjM786BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 238EF134C6;
	Mon,  7 Dec 2026 07:55:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id H7mZOGdmFmuITQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:55:20 +0000
Message-ID: <43993eea-f41a-4c4e-a9e3-e46719668dd1@suse.de>
Date: Mon, 7 Dec 2026 08:55:19 +0100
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
Subject: Re: [PATCH 2/3] block: remove unused blk_mq_free_sched_res_batch()
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, mt4022@columbia.edu,
 hch@lst.de, mkhalfella@purestorage.com, bvanassche@acm.org,
 kbusch@kernel.org, josef@toxicpanda.com, tom.leiming@gmail.com,
 tz2294@columbia.edu, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261203152318.654390-5-nilay@linux.ibm.com>
 <20261203152318.654390-7-nilay@linux.ibm.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203152318.654390-7-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	FREEMAIL_TO(0.00)[linux.ibm.com,kernel.dk,columbia.edu,lst.de,purestorage.com,acm.org,kernel.org,toxicpanda.com,gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -11.79

On 12/3/26 4:22 PM, Nilay Shroff wrote:
> blk_mq_free_sched_res_batch() is not used by any code path.
> Remove its implementation and declaration.
> 
> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
> ---
>   block/blk-mq-sched.c | 27 ---------------------------
>   block/blk-mq-sched.h |  2 --
>   2 files changed, 29 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
