Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262662;
	b=RroB7Vjixsl/7N3zNpvzFLKFhdDe1UHoj1VKZNhKCeUcKb+hc3llhSrQVhPrdGthnMzC
	 WsJJfuDPQD10W+wQr4LJRRTGzGyXiaC9bUig+5wm/iZzva7XrAVeUzIQKgyBJezNvTQ9f
	 f9l7K3FKRnyR0XTM283Pf14Whk536c/2Rm1rbehjX4Zsd3dmxuXTTXAzn8PdYQbjFu0bI
	 9KMD43tpG9cXLMdo1nm2PGIUYMsGVV7wgGAO7t7X0+Os1sJ0Cqby5CrvOS8plvAcR2B9i
	 MclHm93OgQWkz110jXMYsksZsiP4BKcSLOLI/z3cpI8AqvlT5J40H0pck4Uxuq0F+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
	b=BfERVpG5XsgSlHHpDasDKtyeqDtJKUQ1Kuy5K23zKPLOSPGU2UiLxiVJgP6ZUxXuz0ZI
	 tyr122z93wKgHPEQR32jef03/NBsJSlCOHxBmYrd1HU1rNhELgZNTQKsGYOhCNs7Ejs3K
	 mLeWJu1rP/DfiIpH1CIu4+8LkIf1V5Fwm8oW8dhtnGlZQ0pyG06v/fxrrdswSNhFuSBrH
	 GzADchy3B1IWT4t+hzDYd0L6kBZo6UaaZ1hrzI1HDX6QxJJ088NLXqsJQZV0tUnlUHfmO
	 3mr4jh2iVzIWudSyQLHLTEV21tFO4NAHyqirLQ1+GY9B1sjmTzbEG1gV4rakNwu8qLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E10606A321
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E10606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso7079300eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 21:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262661; x=1798867461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=Ff0mBAGe1PF3WJUc6PozXYj3kDGflBcfQ4JraguSUQ2BKeGj9fVy6nmSsMIpiPhFEg
         uz20XJ3VL1mCKeRqo9AD5GiP1Wn3SYRyhyxOjTuFGsxzYyx3pmCng0NC8Jfkooq7qLyT
         cttmFYKEe7uFuWnRENQr9Nkz3dJa90D5LqtsD5a+z9+uW6kxY3letEEUQPYBj3o4nQG3
         BjbeH6xvs7k1FOEJOPu/qIw2hJIYya7TPwYt6KZsmiKiPspnZZ5u1fnyVGl8mtw1NYg6
         TMWhWlLnFIFOQo5ZVSNVo92G7uicwr6UwbPpX3V/0QDELNxxIbnWwp2lO1C16AU6nXE8
         JSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262661; x=1798867461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=n+/GkRPGX8p12v12IWXKUp3jNZVas0lIAWRZcWxlOsl4Fes4XiFtYQJmAkURZyvTrW
         664lvY752tI6DOwRB9iaRN01TGS7Q7mQDJ61NsBsMXhEYL99zAiy5WCZ6/rZeJjAZj3a
         LWdXz04sCcy4wAJFgSSfJO1T0ViXzWChCGQnjYbNyfdUfomO4D3ISHH+HJp5M53K57DE
         Sa0U5IRlRxME4iUAFUeWX0K70OceNkU/xXHmExccwW4MgPszTbgx5iV4/4wVIKDR/Dxi
         +kFu5ChBL1jQyFxxhI/NUp9slnMe2xjiPf0BpA6kAlhOPckjmVEdRo+BtnnX+BT9Rlzp
         FEvw==
X-Forwarded-Encrypted: i=1; AL+hErHu52KfGtntvomgKxq/tRqS9NsKEzgcn7PRLL8CXzEaAxtFQTVsKuyQZLpqocLPiYurzq5T8ylq22pfOcb5uYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn18uj85SmuiM85BKweJITqxp6nmmNliPBREcCsYBk//F2q49c
	eQCDeIJ8qrP4Iwde6jP8udaWlx4SSCAMK9mCP9SOFX6vWdIUEKcRAqnT
X-Gm-Gg: AZFdTZcJroRiz3QguoLe/Z61tqeZFQFHA0Wa6MWRrPq3zmdrNFPn/xtf/uzrlf96dQM
	xPCoHrdwCJtBgFErkvon5iUu4IVWCUe+glqBgURhjurRJMVlT50M7KhLrNsedf5DwX1BZgDs4Jf
	eGEd9qsPUkt28EkMpwkoN5y/Vo8AVO9DovSV2qMGcdnczbHDA2RiOfodyOH+LtU3I+4SdcsRH9U
	cw4ySmewYQm9tcSkxL5A80R8D9cT7ILA4CICBwFtToXBw9PTrSYgXba1UP69H93+ZhC8LV7d2ux
	GRJP13aSe7J5QEoQYjPWMRHjRuiNKQAq0NNT+iDodr0LBmrKenbkLFZe/C1TbFB5I/lmw86jspd
	ZKsrIpVHddMEpZKdD/sWZKTR/ecwMOquw3R9EPE0O7SE8w9bclTkljf+KDWDdipFRmbsuB35Kz0
	ApoFOEANJ+Ze9wMzqxrRJmWd+U9+GgZ8+y9NfOzo3BrE1tlL6UG5Xdp1fT3b/sGguvstl3L/TlE
	Ju4KfeKrPNZQnvIxN0Bh8oRiti/7tE+VF9XQ/d9FlzgFcVcBl4mAM6mcbLkkx0D8XjKhbbptH/n
	WZkszc9FUkAJ8I9VNwpyyDFAiTNoO/VGT9pM1OXSlt3KyAFwlOuBSjZ195ZlGEC4zGYiH8PaWbB
	ZvqKpuDLFub20YTMlo96uuC6VyEG6CicNSA==
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr21829972eec.5.1798262660688;
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm33305343eec.29.2026.12.25.21.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 0/6] locking: Use compact lists for lock waiters
Date: Sat, 26 Dec 2026 13:24:10 +0800
Message-Id: <20261226052416.87131-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Mutexes, rwsems and semaphores each keep a pointer to the first waiter.
The waiters form a circular doubly linked list, so the first waiter's
prev pointer gives direct access to the tail. This saves one pointer
per lock while keeping FIFO insertion cheap.

Each lock has its own code to handle an empty queue and advance the
first pointer on removal. Walking the queue in either direction also
requires detecting wraparound. Commit 0adc92b910b3 ("locking/mutex:
Fix ww_mutex wait_list operations") illustrates how easy it is to get
these details wrong.

Share that code in a compact list (clist). Its head contains a single
pointer and each entry still uses struct list_head. The sizes of the
three lock structures stay the same.

Patch 1 adds list_entry_safe() and a KUnit test. Like hlist_entry_safe()
and rb_entry_safe(), it returns NULL for a NULL node pointer. Patches
2 and 3 add clist and its tests. Patches 4 through 6 convert semaphore,
rwsem and mutex. In the mutex slow path, check whether the waiter is
first after reacquiring wait_lock, before deciding whether to request
handoff or spin.

Lai Jiangshan (6):
  list: Add list_entry_safe()
  list: Add compact lists (clist)
  list: test: Add KUnit tests for clists
  locking/semaphore: Use a clist for the waiters
  locking/rwsem: Use a clist for the waiters
  locking/mutex: Use a clist for the waiters

 Documentation/core-api/list.rst |   9 ++
 drivers/acpi/osl.c              |   2 +-
 include/linux/clist.h           | 223 ++++++++++++++++++++++++++
 include/linux/list.h            |  13 ++
 include/linux/mutex.h           |   4 +-
 include/linux/mutex_types.h     |   2 +-
 include/linux/rwsem.h           |   8 +-
 include/linux/semaphore.h       |   6 +-
 include/linux/types.h           |   4 +
 kernel/locking/mutex-debug.c    |   2 +-
 kernel/locking/mutex.c          |  51 +++---
 kernel/locking/rwsem.c          |  85 ++++------
 kernel/locking/semaphore.c      |  39 ++---
 kernel/locking/ww_mutex.h       |  27 +---
 lib/tests/list-test.c           | 266 +++++++++++++++++++++++++++++++-
 15 files changed, 586 insertions(+), 155 deletions(-)
 create mode 100644 include/linux/clist.h

-- 
2.39.5 (Apple Git-154)

