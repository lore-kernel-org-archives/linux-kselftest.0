Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724184;
	b=Os0TdRC0m2rktuLjfSzIx+kS5fQGkTK+KEHt9cSudD8oYlPgvN4DjxiTITg30JPcE8za
	 LR6WNuuDlFq045RjsPsKtnns8iHWWNWUzQSiY8S5XCfnLrMd6xgoB5nEyysMuin8+pTKK
	 a4HuOklrfA7bYlprvELhQH4Crlj2s+6vm4f1dWWAeEWfSxGKoAycfrimbon6qdmdB57ht
	 ru6AtjL8rjJzxqzQwIP0kmXHtuAU2jiLZP58squhSkObZIUliSFlw/W4RMaZMp5897fPe
	 qBMArZImWPRqLDoQaTeAPrSi7B2y3/xPugIJbIE0M/q8MgeCtPnY+IOczqnnvGsZdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724184;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=P65+JIXVI+7fpk6j9tF+Yfq+2f1leJEjulkjGNAsZzk=;
	b=ZH8yMUh9IjWukp/b5ILinABHHskK3UUNAa5Bfr/0ZuUmEp/Ja8EHnJM07NsCyFr635MP
	 cv823owxUpAZv00xlTrVC7I2EQWY5x57awE0vNTeXXKnjJZCfxlhMG0K71FscCHMG7S5G
	 vhnQUELggrGl7dh/tAxYv2vi3isoN1RVFyOkbS7+xg+fi1cDAAjtETVveVZGtA0aNc+Nv
	 yuxg+oQdCKimqRVr5gwaegwwmtOJwS5scXY7vAOTWHYNP6DST2mdb0BzdI0EDBJ9fGMUS
	 o14Qjzz6OObJABdJH1VvKnq3Na7dGxAC7Fa49XQPnvwlyDdRCo3jscSGNUdbmEn6h4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pQEIghDQ;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36CD606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 13:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36CD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pQEIghDQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P6
	5+JIXVI+7fpk6j9tF+Yfq+2f1leJEjulkjGNAsZzk=; b=pQEIghDQXan8Ql994d
	dd4CNBLQUOTi/AGZMQzGqH60yO/hx2Egb2EMdMSfk9463oVWuUj5mUF2+LCavA8t
	VmBH7YAKShEWZnw5YLXslZKdvVjGL2Qk9YXzaNJl2G96y+cIaHxNvSmcux3HZ+km
	QY3Db/Lg/iXY2YCYOC8yQg3Fc=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3f4YxWjZr1RmgSw--.8202S2;
	Thu, 31 Dec 2026 21:35:46 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com
Cc: brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH v1] kunit: Free the warning suppression handle via RCU
Date: Thu, 31 Dec 2026 21:35:43 +0800
Message-ID: <20261231133543.746426-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f4YxWjZr1RmgSw--.8202S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr1DJF18Zw47AFWrGF13twb_yoW5KFykpa
	98KFyvkrs8AF1vgw4kJF4xKF1Skr1fJFW3try7W3y5W3y5Wrnava9Fkry3Zw4Yyrs3Ca1j
	qrWUK34UCFZ8ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piYhF7UUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC-BIL7ms2WjLiRgAA3a

kunit_start_suppress_warning() allocates the struct kunit_suppressed_warning
handle with kunit_kzalloc(), which registers a plain kfree() as the
release action for it, and publishes it on the global suppressed_warnings
list with list_add_rcu().  __kunit_is_suppressed_warning_impl() walks
that list under rcu_read_lock() on any CPU that hits a WARN() or BUG(),
via report_bug(), warn_slowpath_fmt() and __warn_printk().

kunit_suppress_warning_remove() unlinks the handle with list_del_rcu(),
but the handle itself is freed with kfree() and no grace period in
between:

- If the suppression is still active when the test ends (a failed
  KUNIT_ASSERT_* makes the test thread exit through kunit_try_catch_throw()
  without unwinding, so the __cleanup() of the kunit_warning_suppress()
  block never runs), kunit_cleanup() releases the resources in reverse
  order: the cleanup action that does the list_del_rcu() is immediately
  followed by the kfree() action registered by kunit_kzalloc().
- If the block is ended with kunit_end_suppress_warning(), the unlink
  happens right away and the kfree() at test end still does not wait for
  a reader that obtained the node pointer before the list_del_rcu() and
  got preempted inside its RCU read-side critical section.

list_del_rcu() only keeps the node reachable for such a reader if the
memory backing the node stays valid until the end of the grace period.
Here the reader keeps using the handle after the kfree(): it reads
w->task to compare it against current, and the list_for_each_entry_rcu()
loop continues through the freed node's ->next pointer.  This is a
use-after-free read that triggers whenever a WARN() on another CPU races
with the end of a suppression block.

Allocate the handle with plain kzalloc() and release it with kfree_rcu()
in kunit_suppress_warning_remove(), after the list_del_rcu(), so that it
stays valid until every reader that may still hold a pointer to it has
left its RCU read-side critical section.  The lifetime of the handle is
still tied to the test: kunit_add_action_or_reset() runs the cleanup
action if registering it fails, and kunit_release_action()/kunit_cleanup()
run it when the block ends or the test ends, and that action now owns the
free.

Fixes: 85347718ab0d ("bug/kunit: Core support for suppressing warning backtraces")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 lib/kunit/bug.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/kunit/bug.c b/lib/kunit/bug.c
index 8579235..0926bef 100644
--- a/lib/kunit/bug.c
+++ b/lib/kunit/bug.c
@@ -11,12 +11,14 @@
 #include <linux/rculist.h>
 #include <linux/sched.h>
 #include <linux/sched/task.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 
 #include "hooks-impl.h"
 
 struct kunit_suppressed_warning {
 	struct list_head node;
+	struct rcu_head rcu;
 	struct task_struct *task;
 	struct kunit *test;
 	atomic_t counter;
@@ -33,6 +35,7 @@ static void kunit_suppress_warning_remove(struct kunit_suppressed_warning *w)
 	list_del_rcu(&w->node);
 	spin_unlock_irqrestore(&suppressed_warnings_lock, flags);
 	put_task_struct(w->task);
+	kfree_rcu(w, rcu);
 }
 
 KUNIT_DEFINE_ACTION_WRAPPER(kunit_suppress_warning_cleanup,
@@ -57,7 +60,7 @@ kunit_start_suppress_warning(struct kunit *test)
 		return NULL;
 	}
 
-	w = kunit_kzalloc(test, sizeof(*w), GFP_KERNEL);
+	w = kzalloc(sizeof(*w), GFP_KERNEL);
 	if (!w) {
 		KUNIT_FAIL(test, "Failed to allocate suppression handle.");
 		return NULL;

