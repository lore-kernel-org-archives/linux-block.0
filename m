Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905340;
	b=sQ5GocbUyQtYcoYkme5vQcX1uMwaWFW4D6tCWt802Em2KfE1vXA+nz6B7plyRhW8Q17a
	 Oh9Y1x/gsEIv4fUflEyY2dc87QzXPyT+B4m3IqPA7DoLq6bC31SlIDDjVkeikCCAT1C7v
	 CjUvHdSfmW5yLYZKA/UuRWhIlGIV9n3hJM4dh5VE5rBflrh5F2CIb1XquAqjVNPz5XI0W
	 NLu3KZx/5W/FxY5WwHMROO3Y9hKq3SiWP6TcHBiZbX23ilMCra3punO7nN6PFr4fTZu1y
	 TLenjpJU8dsG8zxmVyYxLnt5ocn1ayPvhi315tl3G8wSikGF1MJ6NkgYe2t/4SJzfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905340;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/DSoaqEXBxy9YSMsmUPm39fVXz9JlCW/DBarVbbE3yQ=;
	b=B6V5vscWNBse4rQ4UILM+KcTlVvTxFEcxVO7ItgCDwJvRxYYGcosWWwJnMn+1rjtw/ad
	 ZkM87XLG5z9yy3LShCKAGJrGAVeXWQboCzO5qJjDfpfZ90hiy8s5Ib5JW0BONH8RQK5eZ
	 idkgwHRAXFYqcBjCwPVQ1+tBNIbEk9qKIiZ5I0kbMv6OXxcsNFfNLC62euKYEryuSfLh6
	 SGl81KBGyLnFWV+5LKTNGRQEhO7HL2PKTPaDy7InogQHWzDfEk+x8sx0kDpSSXGNDxMHA
	 blRbMNoZLRxYPTIYdnMNE9XSX/VuUPgd6eSXo9j1eNa6mYnWmBVb4Q3DGIM5aIh3RXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjI7UFZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DEE606A31A;
	Thu, 10 Dec 2026 12:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjI7UFZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62F61F00936;
	Thu, 10 Dec 2026 12:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905340;
	bh=/DSoaqEXBxy9YSMsmUPm39fVXz9JlCW/DBarVbbE3yQ=;
	h=From:Date:Subject:To:Cc;
	b=BjI7UFZIopRiwOCqAcfF2e+qxNlbl08xoqCManSaDEiIw0hESHK9wjDOW3XllKqfG
	 3tMtXyDAVb4ZDmt5ajgF5RQRJR4zOD5na4nJW6i86sS3eANkmcifWjSX14oGgl4eSJ
	 K7ZDFZn2O4n/1/YOLFAPhBZPEG71Ybg7cjudPELamT/gXTaGvDdYsHgbToy3R/aq37
	 v4vIs5Y3+Q4oHfse/CzdCn7qYDU7n/tYknffWh50y+BWVZ0HA/CwqEcgu0h4Lnjjyc
	 zI0pKXvGeHntIlz+7/tJQEcWz/w3f6sQB3Avs02A7pob9umZC7ThGgya8NpTK1XLZS
	 jgdxnOLEjN9PQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Thu, 10 Dec 2026 13:19:00 +0100
Subject: [PATCH v2] block: change arg type of blk_mq_update_nr_hw_queues()
 to unsigned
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
Message-Id: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
X-B4-Tracking: v=1; b=H4sIALSYGmsC/32NwQ6CMBBEf4Xs2TVLIQQ8+R+EQykrVE1LtoAaw
 r9b8G7m9JKZeSsEFssBLskKwosN1rsI6pSAGbTrGW0XGRSpggoqcR47PTEOL3S+44BaeqxyYsO
 GspI0xOUofLPv47Vufhzm9s5m2q/2xmDD5OVzaJd07/03LCnGVLrVeU5tpvj6YHH8PHvpodm27
 QsxQSTUyQAAAA==
X-Change-ID: 20260608-update-hw-nodes-arg-940ecec0380a
To: Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4430; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=U8bNO/mHMWaNgm71M9sMes0yO+y301g6UTfgOsv3Gko=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGpi7YQFWcKk5C1gV8a6z2pEnQdaIrps914Tjc
 FLKiSb03V2JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxqYuwAKCRD6UCkIqsW9
 0A/bD/0d0qPAIQhEnW5oTpV/qBVZSFzRR+AC61l0+oiwDj2C0oBCLfzfkhU6RjCXbqKOv1urjWU
 1yjC8jlg0biV9aXyRC917Xn3PjSI46wchxjoa3p53TYHwTZIXjoz4RViT3cyJgdOHGPAZzhs5Qh
 SLTAI6EKp4GA8QDz8pvk1URk2J5YZ74pcC/u0G1uQXrCplmoipImDeYpceItvJN1IxEP6ojLHz5
 qRQNrvIEHmaickH9gVyDZlHd+CQLbl2x73RKOEBjnM2iQpNdiyHjDiyQLyKcYfHN4syCZxzfx2Y
 VQFmLiEXF9AL0OXX+svnPX7pHgyBHP1Uxrv8CzX9GxibYMH+ULrLqNe+6AWChWbqFTYeQy6a/yp
 snoJjOTBPdcJ2zN1b4tyQQWFiSqmdD6tYWDmMDZFCu76pQsBuoMecC+LRPljQmC6kIImv9XA90g
 ThcB8tabD33XHXj+1Lo226SMXdO23FMQ7Yn/Vv0pYh9zygb39jTVmgy/cUjqAKvo4KnQalumIbQ
 tA4pDqdNkPgO4IRFmkpp8HUFlpjx0lWUudkxZxQfVtPZE4YokMo6mL1bs+RhM6ibq6LkbCjYrUz
 FalZVhrDof9bjWpBtu6Y5UZP6WF5oQYyjL1bXxQteBmpjjlp5urPdV1y3ujKUaan0OkVeDjoP3P
 nm8FOamFVdglvig==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

The parameter nr_hw_queues of blk_mq_update_nr_hw_queues() is a signed
integer, while the field nr_hw_queues of struct blk_mq_tag_set that it
updates is unsigned. A negative number of hardware queues has no
meaning.

Change the type of the parameter to unsigned int to match the field.
Cascade the change to the static functions
__blk_mq_update_nr_hw_queues() and blk_mq_prealloc_tag_set_tags().

This is a cleanup. It does not change behavior for any practical use
case. The result is the same for all values up to INT_MAX, and a
hardware queue count above that is not realistic.

This change is motivated by upcoming changes additions to the Rust block
layer API. Rust has no implicit conversion between integer types, so a Rust
wrapper for this function that handles the queue count as u32, the type of
the field, needs a cast or a range check when the parameter is signed. With
an unsigned parameter, the value is passed as is.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v2:
- Retitle the patch, it is a cleanup and not a fix (Jens).
- Reword the commit message and drop the claim that the signed type is
  wrong (Bart, Jens).
- State that behavior does not change for practical use cases (Bart).
- Describe the Rust motivation in the commit message (Jens).
- Use unsigned int and %u in the fallback path of
  __blk_mq_update_nr_hw_queues() as well.
- Rebase on v7.4-rc2.
- Link to v1: https://msgid.link/20260608-update-hw-nodes-arg-v1-1-19aba440b32e@kernel.org
---
 block/blk-mq.c         | 17 +++++++++--------
 include/linux/blk-mq.h |  2 +-
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 5ae22d556540..65835caa2922 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4857,10 +4857,10 @@ static void blk_mq_update_queue_map(struct blk_mq_tag_set *set)
 
 static struct blk_mq_tags **blk_mq_prealloc_tag_set_tags(
 				struct blk_mq_tag_set *set,
-				int new_nr_hw_queues)
+				unsigned int new_nr_hw_queues)
 {
 	struct blk_mq_tags **new_tags;
-	int i;
+	unsigned int i;
 
 	if (set->nr_hw_queues >= new_nr_hw_queues)
 		return NULL;
@@ -5171,12 +5171,12 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 }
 
 static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
-							int nr_hw_queues)
+					 unsigned int nr_hw_queues)
 {
 	struct request_queue *q;
-	int prev_nr_hw_queues = set->nr_hw_queues;
+	unsigned int prev_nr_hw_queues = set->nr_hw_queues;
 	unsigned int memflags;
-	int i;
+	unsigned int i;
 	struct xarray elv_tbl;
 	struct blk_mq_tags **new_tags;
 	bool queues_frozen = false;
@@ -5232,9 +5232,9 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 		__blk_mq_realloc_hw_ctxs(set, q);
 
 		if (q->nr_hw_queues != set->nr_hw_queues) {
-			int i = prev_nr_hw_queues;
+			unsigned int i = prev_nr_hw_queues;
 
-			pr_warn("Increasing nr_hw_queues to %d fails, fallback to %d\n",
+			pr_warn("Increasing nr_hw_queues to %u fails, fallback to %u\n",
 					nr_hw_queues, prev_nr_hw_queues);
 			for (; i < set->nr_hw_queues; i++)
 				__blk_mq_free_map_and_rqs(set, i);
@@ -5274,7 +5274,8 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 		__blk_mq_free_map_and_rqs(set, i);
 }
 
-void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_queues)
+void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
+				unsigned int nr_hw_queues)
 {
 	down_write(&set->update_nr_hwq_lock);
 	mutex_lock(&set->tag_list_lock);
diff --git a/include/linux/blk-mq.h b/include/linux/blk-mq.h
index 1a2f8d48adc4..57b113e9da43 100644
--- a/include/linux/blk-mq.h
+++ b/include/linux/blk-mq.h
@@ -977,7 +977,7 @@ unsigned int blk_mq_num_online_queues(unsigned int max_queues);
 void blk_mq_map_queues(struct blk_mq_queue_map *qmap);
 void blk_mq_map_hw_queues(struct blk_mq_queue_map *qmap,
 			  struct device *dev, unsigned int offset);
-void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_queues);
+void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, unsigned int nr_hw_queues);
 
 void blk_mq_quiesce_queue_nowait(struct request_queue *q);
 

---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20260608-update-hw-nodes-arg-940ecec0380a

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


