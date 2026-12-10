Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938747;
	b=4s0noGS3pUUTsakCMSZpWTc8//ohcAMMOTGOzx14hphdZZlw6ovDxvREYxl8BRRnfuKm
	 ao6Nz70gfCoNQa52TMrvfHDbkxfCWxzkgsG+aWGJFEZc7dJJadmv2qHilyhfdemz9lpJX
	 vmpwtBSje94j3bUQLVwXUI4s9Cb6wmy3YTmpsCk6ianRu0WpSMekUpYg1PmbpbTMV0v10
	 E82O84tbxxDzP6mnLhSahJXyMig3MVoNb2nsXb8QJIeJp6edDa3jCCzryNvFVnPAYgGqC
	 0Cq/IU1526TA/T+HTT08HGvo15WevAjD4uS07dj/9Bz+Chy2RTA7fZoiTbtom7BpMbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938747;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iAg09tU3w/OSuC5TwPzGlvz9OwQKKOVVf9tWwH9Qiug=;
	b=JoADPb5OA3U1QW1FIJdSnr4GErPtbfHwbRwCgnyy1PHQbpxmBs5JPKxjN4lJQEmRcdCg
	 bjtQ4RAxKTtWY+lx+eOUk+oC5K4cho4SuznFJgCk4GFX2WUJjNp9dpcW89mvoUfHIUTzB
	 AzThVdKD0hy+JTAKwDOeQYVI5Uk+E6EjqKp2KK4SilPi70+33ADRhXPLHZfVAKuRT8k3K
	 joHz+9XYpOelUd8XAD+mesp2zH6VMCCixu3KlqIvdego4lxWri6zGm1+yuquiCQOFmeQn
	 Y/OdyHK6j8fQm/aGqkYx7mjuYctvQsdSEA304lBroRESfmn/LyrJ2e9T8TrOtFsH69A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C671LKy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA031606A698;
	Thu, 10 Dec 2026 21:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C671LKy2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796938747;
	b=c2OUCjbE0WHDOGuyBVheY8iALhYF6+amOON1Pa8XUP5sGuct9BRIceK5ub0KDpqt+v0q
	 MyzGqTsEJFzzMvt5GQA0EHnNNutbQtdXqbYn7UWp3/sV6nI28lQHauTQC21J6KSFqXwC3
	 S428lRlKgPxZetCgd4mNWer99vGMpD9mTDwpCSw8J6ifICMfXUVa5fURFeGnjD3wNh+pc
	 PeIaw6peJNmt5ddg4plLu8v63jxtbUuQ/9YJBnNixQnX7mIEhl96bWiNeJFP/7Y3TmK0C
	 mgCRaUB3u2vm09AtQWQ1ER0nEysdQwkGDhVjpMa22h3MSxDv8b6UwcV9BMBjR1jbWLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938747;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iAg09tU3w/OSuC5TwPzGlvz9OwQKKOVVf9tWwH9Qiug=;
	b=h/BK3a/Rd990UXYOBCGlmuwv3JfDFNYkwDJWDangzVRNJlj6VnhajgTAClFybEiUBZjh
	 81L6WumiN+OZvj3n4s4xg4if9TP6hg891gihY7hq1ytf5sGSq/vvc52obiP30mFfRh0AZ
	 ksEb03k4z/+2mbCJOpwn2QL0TEa7/LV10wmOp9koazgW9BX2soK636nJv10SrEYRgWXoh
	 fNYuVLNnpAhlRRvmVfShSxlUFSs0du4Jucw6zeXfizBynCmHiTFMExF/NNJdY0bbyn8ZH
	 kMQ0yEXFH6DCr+7eR/N4lzfBpdj2VfALqtgVuXFGkjScaqdMhogkDBBpWX2mxXH1NfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 068BF1F00A12;
	Thu, 10 Dec 2026 21:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938747;
	bh=iAg09tU3w/OSuC5TwPzGlvz9OwQKKOVVf9tWwH9Qiug=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=C671LKy2BELTl7lsYnKkdVnAqo8irm6xMPMBSoV0IZfCo/rEXbA09IhBFsRO6ksaq
	 eDSpyNSzOr3sDpl1f2Xjp5aXBI/Hdfu3/nEvckTsYcfZ97zMuGzuCQVWAu8eb7pN1P
	 Pc8jaPUvVViOcRIDEZ62+FJecuOFX+dbAhKrbNhmN4vaLko5hFNL+2Nsp415OyH3Iz
	 lletupuNqXaN56SkjUlpr2AsrLFYnlswMYatTD2X1txurxSj6ReJoIhLd5JRsVkWhH
	 5Q2jsy+YlYio/TNQXv1RtoiHFYX39ZKQ/Jy09aCnBMEmenQamrZSrZIo6+98HUicEg
	 fkgQ+sYnNejBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59DF252324;
	Thu, 10 Dec 2026 21:39:06 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 15:39:06 -0600
Subject: [PATCH] rbd: validate striping parameters read from the image
 header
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
Message-Id: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPobG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3eyk0nTdHCMTSxNdi0QDQ8MUcyMDSwNTJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAKsrkp1uAAAA
X-Change-ID: 20261210-kbug-l2494-8a011d720905
To: Ilya Dryomov <idryomov@gmail.com>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
 Jason Dillaman <dillaman@redhat.com>, ceph-devel@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796938746; l=1994;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=1JRPikGEyAjkVmohuwut0AHpPfFk5c8gq3lZFm9ItRE=;
 b=YLr2sQoFYXDqgQd8YbyyjKRr7c4IyXvB5rhKrcjmEh2kbRcV0Ib6gebEKS3RIDbFu+ahkHOoo
 buajfnOkABqDzw/vcHBDOPfOTdcgjj82ZI16R20SooDAhRY1KvQ857y
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

rbd_init_layout() stores the 64-bit stripe_unit and stripe_count from
the image header in the 32-bit ceph_file_layout fields after checking
only for zero. A stripe_count that is a multiple of 2^32 is truncated
to 0, and so is such a stripe_unit; a stripe_unit larger than the
object size gives zero stripes per object. The striper then divides by
zero in ceph_calc_file_object_mapping() or ceph_get_num_objects().

Fail the header read if stripe_count does not fit in 32 bits or
stripe_unit is not a factor of the object size.

Found by a static analysis tool.

Fixes: b13318521776 ("rbd: allow "fancy" striping")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/block/rbd.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/block/rbd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..ce636108c68e 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -6706,6 +6706,16 @@ static int rbd_dev_v2_header_onetime(struct rbd_device *rbd_dev,
 					       &header->stripe_count);
 		if (ret)
 			return ret;
+
+		/* zero means default, see rbd_init_layout() */
+		if (header->stripe_unit && header->stripe_count &&
+		    (header->stripe_unit > rbd_obj_bytes(header) ||
+		     rbd_obj_bytes(header) % (u32)header->stripe_unit ||
+		     header->stripe_count > U32_MAX)) {
+			rbd_warn(rbd_dev, "invalid striping: su %llu sc %llu",
+				 header->stripe_unit, header->stripe_count);
+			return -EINVAL;
+		}
 	}
 
 	if (header->features & RBD_FEATURE_DATA_POOL) {

---
base-commit: a407f99619029b76548774af1006319f810bb345
change-id: 20261210-kbug-l2494-8a011d720905

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


