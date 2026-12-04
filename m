Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353019;
	b=zxR2z2mQGUzBhVbwCES0aUBjz3Hl+IFJHIXxR8XFXkYas9WVHnnA5h0k/7UvPyECK9jf
	 K4PNe6NyyWaOu4jvP6YL7+XqiZxadVfLIaa7o2vjT6+5eSvHWZxVN7vdiuB4p58dQW4vb
	 li90oP4vZEsMDbCTJxRZGlnpAapvlBAMp1l1AoPSZushW60GgYWU/fpEOGeUfB0PPL1RI
	 4TlaorYSPTQY4DXX5k0W7pTwmgvAKafJLJUeY/V8cGeHI5dWBdUpMV6dc+IoOvNVIEufU
	 GMPqWa1RNZEsTBtfL1pZu/r/F9b+8bq5QHNN7zHtBC/4U978rdBapEQ61/uE/ouiaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353019;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=miLX2Xa0Zgn4VBkQ4XfzkatOrgec7n+J+1MUeHipQqI=;
	b=0raQnTIW1ZLDM8baFZAHoPE4nAkeeSULqzU3sQveleYAokblxEGoQ3NtBvWIR7ABEr2U
	 843LCBYwP7CEhTe73Hz0NWinlWUCLOnwxqpkIvizOot21CV4Y3+oS+FMcNRVA6OI4WR6m
	 pTERHyTddJbD+jzWz0wwhvR01/oJnj8E52bv1QgOc0v4GXQCV6jYpaTYYLLUZkI3JTwRT
	 GWZm6V1tgMxKT0bYHB+EVe4PgkkI/MZPn+lDj8a16UfWMNDyGPYPGrLD/bXD520vSPzoi
	 +ZNhcI0+qg9fEUEXhlCkZrz49rLnNbz9kLoGWjgkK7G5MA2st06Ds2iOwunseEqbQ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BOF84kDv;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C1606A32C;
	Fri,  4 Dec 2026 02:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012C1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BOF84kDv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796353004; bh=miLX2Xa0Zgn4VBkQ4XfzkatOrgec7n+J+1MUeHipQqI=;
	h=From:To:Cc:Subject:Date;
	b=BOF84kDvdOS8f/O7kl4oG7fk0lM9WMebMMTzk+a2Kqd6aq9t87QMvNfeNOucWZqUs
	 q8nDmmzkHntdPo4UtdjbRJhq+GkOq9l9pND93FdxL1QEfwEDuaAhmHThOgK2d62NmO
	 iqkMjT4WylNgQfMjP9Q5281X53XX0gLHVGCqaTN8=
Received: from archlinux.localdomain ([2409:892b:6702:9cef:e5db:2bdb:aa25:5a00])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id E2A1AAED; Fri, 04 Dec 2026 10:56:42 +0800
X-QQ-mid: xmsmtpt1796353002tgeu7ncyx
Message-ID: <tencent_D32781991C87D53E3D2DEED9C25AFE752509@qq.com>
X-QQ-XMAILINFO: OOO9dHjlsLs7aursFDWWLILs1zeNF5h/yGCAICdjidVUewzSXp0W7X6QdnkKkc
	 487ZqBo1ZMLiHKTeH6txK5zFEWu3FLZ9Ovuj5JSad3S+ANj4narkMi5SvRIt6+llwizNTRaSldwX
	 kMI0e3fsZLIxgCrXiMnAM+yL1gRNac9crzPK5n2ZTFUBknXshOfLCi97ZII2pfPmzhRazKH02TeJ
	 gJJ7AiGdcqcTfTmVoS89w/Tqo8Gz/QTU4u26ObCm+kmJfS4RAC2pENep8GM7pkT2PigXAaSL9ftJ
	 WDOyrpiY6C1eUXJaVFCoumf75LjyymaVcLbJh10Y114ZQpKKaUNJh+K9Arvpgw/TVu/ch5DREZns
	 QGPWAvGzt7nUjZK2BzNN8CnIVurtQ34njJHXhCG3CAxgy2URl5YP02pee7BFEfaLCClIa97y7NaD
	 /WnwVbeUemkpY/ckuZvUsrUosTtMYgLgpOP4faTaEU0p6JKzA2skxzN0AaqT2ZWHXmbhm3DnhuxG
	 ly0mGf0OJVOeXL4fWXN+2Xnw/QYNedr6MxdDCVK54E6vbSFhNK8ulAIW+STadq3DIyVTD0ulmX1i
	 SuIUmLL5O35yWN9KtQTJ7dX7V0CO50jc9V9m0KyVa7QxApFLLYo7RJkNlIxkVUzm7nWX+0hp/KOl
	 eXtyeXr80ItrYId7L4vtXDNmA6EqOT/hxWd+JSKPGvawe0Cx98sBpAjMFS8Ys8qw8nmQ7J5pI54y
	 0n2UucIebvczvePLYacv5NCiKahKYSt9qNcTrBRJmG5WvhOIgff2+F1qr5QpG7Zp3UHqx3rXOGTZ
	 HN1KV/bsGAUezmvUSgCaPxUjqnEzkLQ9ofQ03JJMOPihrOYOkfZYvsvhjk52dhE+muWRTu8S0WlK
	 EmiC/Ie8ufFBVRh9UZEDsNO8S3w/rLNo6j8QS/U9I2pWLGCsb227hYtzrf7m+R7daMx1p5KzfXP5
	 /5UjmZLlAZLYB777bGloyGvav13wmLWZ4qKuwqM0QuCNUQ3P/lJc3zG5npickr/eb/mQrNOmMwro
	 osaZ8yEgnXUYDA3ooHJLPDcOCRe7Q2xwdS6wWjpdDOYr+7US0s8G++FAIFDQM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Miao Tianzhong <3514767322@qq.com>
To: brendan.higgins@linux.dev,
	david@davidgow.net
Cc: raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Miao Tianzhong <3514767322@qq.com>
Subject: [PATCH 0/3] kunit: add attribute API tests and fix two filtering bugs
Date: Fri,  4 Dec 2026 10:57:19 +0800
X-OQ-MSGID: <cover.1796351229.git.3514767322@qq.com>
X-Mailer: git-send-email 2.56.1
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

This series fixes two bugs in the test attribute API found while adding
unit tests for it, and then adds those tests.

Patch 1 fixes parsing of the kunit.filter_attr= list when the list ends
with a comma (e.g. "kunit.filter_attr=speed=slow,").  The empty trailing
segment was counted as an extra filter by kunit_get_filter_count(), and
kunit_next_attr_filter() then left the cursor pointing at the beginning of
the string instead of terminating the list, so the same filter was parsed
and applied twice.

Patch 2 fixes a NULL pointer dereference when filtering on the module
attribute.  kunit_filter_attr_tests() evaluates the filter for the test,
suite and default attribute values; a test case without a module_name
yields a NULL value, which attr_string_filter() passed to strcmp().

Patch 3 adds lib/kunit/attributes_test.c with parameterized unit tests
for the attribute API: filter parsing (including the error paths and the
trailing comma case), the filtering semantics of the speed, module and
is_init attributes including the test case -> suite -> default fallback,
and the print path.  The executor level tests in executor_test.c already
cover the integration path through kunit_filter_suites(); this file adds
the missing unit level coverage, including regression tests for both
fixes above.

Testing:

  $ ./tools/testing/kunit/kunit.py run --kunitconfig=lib/kunit
  ...
  Testing complete. Ran 133 tests: passed: 126, skipped: 7

Both fixes and the new tests are checkpatch --strict clean.  The four
regression tests for patch 1 fail without it, and the module name tests
in patch 3 panic the kernel without patch 2.

This is my first series for KUnit and I am still new to the kernel
community, so I would really appreciate any feedback on the approach, on
how the series is split, or on the way the tests are written.  I am happy
to rework anything that does not follow the usual conventions.


Miao Tianzhong (3):
  kunit: fix filter attribute list parsing with a trailing comma
  kunit: fix NULL pointer dereference when filtering on module
  kunit: add tests for the test attribute API

 lib/kunit/Makefile          |   1 +
 lib/kunit/attributes.c      |  24 +-
 lib/kunit/attributes_test.c | 492 ++++++++++++++++++++++++++++++++++++
 3 files changed, 512 insertions(+), 5 deletions(-)
 create mode 100644 lib/kunit/attributes_test.c

-- 
2.56.1

