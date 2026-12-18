Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624124;
	b=2mEn6eH15V141K2bW4Hz7w4GdvdHtsmWRoL38y38O2N/R9H64KSEWZ2/Y4SBMtQo/K+A
	 Z+fAErsxBOt0ULXHdnxdabQAm4lhrhA2snpDIXR6zLC/p61NPUokl3yixLfeDiTrrGJJ0
	 DhMBDlNFzV4JnF73oaTsRuvaGjmJkzLc3BidON0C3KwlWn0BcrmIFAGbPot0rzXERpx0Q
	 Ufgqp2CRL/NxUnIl9lmchLz8ds5XmFiIa1p6er4ve3X95/8RZmL955zmAT70BhKUmHJ25
	 felgQZe8TTI37hx7hQqem2Cv1ZXKGJJ3zKakY6KCHPQXwiGLDEefqno3hv16MqF1P+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Content-Language:
	 From:Subject:To:Cc;
	bh=kHYSkLk2qvU/rzz7YdzqHXKbOBCpYDrlFAVEu7QPxNk=;
	b=P4dpe/s5mG/ytUGdpWJ4TIQljQB2IOfMpMuDhSbzzTD2Ziqq6sD27N4vzby5UkJQ9kvc
	 acUDuc9A0C/EcLAu30ZnhEdHDUISaODvNvDLoA23eumF8aCX4q0zo2k5cuxpdhBhDZPfL
	 89H3y8PZWU29xG2bpdUPX/hzVz/545CWg+RzNcjjQmDv/MoMp39O9x+3q3++DQUkhgSix
	 GqqwyIuN7KhaURwHq+5MwHGcO4r7a6FZcA021Q8W/zNR/a/bd05aqv8TNAOHfB+rKyTW+
	 c6zahLhnEZDyqVNziAR8peL3wTziOpmAHJ77aziq2fJnYbBSyuiryPBDRSBSYIN/cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PRQBs+kX;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E383C606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 20:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E383C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PRQBs+kX
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4f14642adb4so1259879b6e.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 12:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797624121; x=1798228921; darn=vger.kernel.org;
        h=cc:to:subject:from:content-language:user-agent:mime-version:date
         :message-id:content-type:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHYSkLk2qvU/rzz7YdzqHXKbOBCpYDrlFAVEu7QPxNk=;
        b=PRQBs+kXjOwUIfN+xCjgHetYM0t0PZ0CNj6TdLViX0JbqJBRbcUlNCznMFH+KsUIC3
         jl/FGvE1Lycx2grOr2z3NOIrLbyJnZMHRq0zhz48tgLZfcTd+cd0YFgr/iImrw5sGsMg
         S5O/uiGNBcHZJ4KyzER4CknzYFL1mdMEbGF5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624121; x=1798228921;
        h=cc:to:subject:from:content-language:user-agent:mime-version:date
         :message-id:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kHYSkLk2qvU/rzz7YdzqHXKbOBCpYDrlFAVEu7QPxNk=;
        b=GhMPGZVbYwMo/9FZVGdsl6H4djF0vx2KfNkIhFrwN0bS2pWuPxewH9OwVM7a6/VB2y
         uSURvHhtkPvOJsujW2lkenEPoMByJqDSatryELENrJYqKA5Aqjj9J4NPZT2ZWDnJjhms
         +svNKzZ3WAYtuAu1GoDPbHrS0DGKXix+68P1DEhEiuac6xzxLaDsi6b+Ujs4lyc3NWw5
         tQsAWdQgm7yzL//pE0HIMrHwlNQksal+9z9g4gCswKGzFeGVQ1AmpvRdjBfpLZaRK7SK
         LfxWZJpAvc/gyzMhKwMtbdGux7GXq1oDkrszHCjYTVLlFQwZpeLU+cuIccW96TJLzagp
         m/Ew==
X-Forwarded-Encrypted: i=1; AL+hErF/kKUaovUbOTWoxabW+KmHyOfmEsAhdObEU2l/SbdXqpoI+7Ywc1vTCqRuBAPZZ0a0AcTaSwPP0LWC9wTB5hA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGjBiT+h3MdNqmgjoa/eSSsdKhiE5+oNP4FPoo95ofKcASPp/g
	c5R3gYQb3q8T3xeVesQ3ZnHaLkwicVwyL1CqSIsqcwYFNeHSe0HOx/vAZDt1dt8YN2A=
X-Gm-Gg: AZFdTZewbb/aDbjnG568si1m2VZm65wUh/w/nwe1PruHPlP2ZI+JpbCbZMURnFPNB1S
	rnge1GJT7Shnw5UlUoU0AcfiWBfhlgP45PzXTCKon8ka5/CT3PcNKCoZvZVWbAM/Wxr+1vv/UZ2
	8a4bJGsCfSySQZg3eZjK87mGhgR5haURknyig5yzRm5aOWVNJ0Z3m2cFdnmZ4G/oWfBqZ3Y8jvJ
	aVXIRJD5EOM4JSBsrEs+3gRkPGdTJ+jcuN3TbUJDAL+EfL8aVKtRLM2MU+yX9FgIgGzIYuTssOy
	n4quPP1XWqk0DXi8UtOUKRhZ2mXiShzdpO900fIbG3GZwYqo9Y1pSfHuT61r8SqA/CijfEjuyoY
	iX4RfKkPh1ymd6vmxX0eMv67CvzolWHGG/ZdwAjCG4z1Fjc7sqRO8aft61PfVHBzqDMrJJGRMFa
	yZ3edTMeTk6XaxX9nVDWMRHLhMcjoP98VlnNDEypBgW1MoM7afQM++jsc7t3VLSW4/++TgWDd7D
	YqVNCIp09d/u9kVC0rB4mQPmclQTR7DwhZYIwwXMV5kbglNXzhJPpfH5/Jhjm5dQ1DkYayGVRME
	cv5l1WAgkc+7TytUFqURhiWyPN+p3oeXi6HWMCPxzCvkxDgyP2wJIlKYyyTw1+OgWPN3WxQjdWq
	dKZf+1Q==
X-Received: by 2002:a05:6808:640a:b0:580:4716:df93 with SMTP id 5614622812f47-583c00d651fmr2623144b6e.37.1797624120719;
        Fri, 18 Dec 2026 12:02:00 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm11152853fac.5.2026.12.18.12.01.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:02:00 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------skNm202pQITxzGYUtYkIAXdM"
Message-ID: <904b2bbb-6797-4ff7-8e5a-c55f9074ef02@linuxfoundation.org>
Date: Fri, 18 Dec 2026 13:01:57 -0700
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
Subject: [GIT PULL] kunit next update for Linux 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: shuah <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 David Gow <david@davidgow.net>, Brendan Higgins <brendan.higgins@linux.dev>,
 Rae Moar <raemoar63@gmail.com>, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org

This is a multi-part message in MIME format.
--------------skNm202pQITxzGYUtYkIAXdM
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull the following kunit next update for Linux 7.5-rc1.

linux_kselftest-kunit-7.5-rc1

Fixes bugs, enables power sequencing test cases, adds new firmware and
rust tests, improves tool reporting, and updates documentation:

Fixes:
- kunit: fix uninitialized err and static suite kfree() when disabled
- kunit: fix uninitialized err and static suite kfree() when disabled

Enables power sequencing test cases:
- kunit: configs: enable power sequencing kunit test cases in
   all_tests.config

New firmware tests and related changes:
- kunit: Add KUNIT_CASE_PARAM_UNIQUE() and KUNIT_CASE_PARAM_WITH_INIT_UNIQUE()
- firmware: cs_dsp: Give the control read/write KUnit cases distinct names
- firmware: cs_dsp: Give the control cache KUnit cases distinct names
- firmware: cs_dsp: Give the wmfw block error KUnit cases distinct names
- firmware: cs_dsp: Give the bin file KUnit cases distinct names
- ASoC: cs35l56: Give the speaker ID pad config KUnit cases distinct names
- ASoC: wm_adsp: Give the firmware search order KUnit cases distinct names

New rust tests and other rust changes:
- rust: kunit: add #[should_panic] support
- rust: kunit: allow same test name with different #[cfg(...)]
- rust: bitmap: kunit: uncomment owned_bitmap_out_of_bounds panic case
- rust: doctest: fix line numbers after crate-level attributes

Tool improvements:
- kunit: tool: Preserve suite ancestry in JUnit test identities
- kunit: tool: remove unused JUnit imports
- kunit: tool: report executor errors when listing tests

Documentation updates:
- Documentation: kunit: Fix bad debugfs path
- Documentation: kunit: document --summary and --failed options
- Documentation: kunit: Fix KUNIT_DEFINE_ACTION_WRAPPER() argument order

diff is attached.

thanks,
-- Shuah

----------------------------------------------------------------
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest tags/linux_kselftest-kunit-7.5-rc1

for you to fetch changes up to 79cffdf134300a8c0e95e26224691263477b5f15:

   Documentation: kunit: document --summary and --failed options (2026-12-01 11:12:01 -0700)

----------------------------------------------------------------
linux_kselftest-kunit-7.5-rc1

Fixes bugs, enables power sequencing test cases, adds new firmware and
rust tests, improves tool reporting, and updates documentation:

Fixes:
- kunit: fix uninitialized err and static suite kfree() when disabled
- kunit: fix uninitialized err and static suite kfree() when disabled

Enables power sequencing test cases:
- kunit: configs: enable power sequencing kunit test cases in
   all_tests.config

New firmware tests and related changes:
- kunit: Add KUNIT_CASE_PARAM_UNIQUE() and KUNIT_CASE_PARAM_WITH_INIT_UNIQUE()
- firmware: cs_dsp: Give the control read/write KUnit cases distinct names
- firmware: cs_dsp: Give the control cache KUnit cases distinct names
- firmware: cs_dsp: Give the wmfw block error KUnit cases distinct names
- firmware: cs_dsp: Give the bin file KUnit cases distinct names
- ASoC: cs35l56: Give the speaker ID pad config KUnit cases distinct names
- ASoC: wm_adsp: Give the firmware search order KUnit cases distinct names

New rust tests and other rust changes:
- rust: kunit: add #[should_panic] support
- rust: kunit: allow same test name with different #[cfg(...)]
- rust: bitmap: kunit: uncomment owned_bitmap_out_of_bounds panic case
- rust: doctest: fix line numbers after crate-level attributes

Tool improvements:
- kunit: tool: Preserve suite ancestry in JUnit test identities
- kunit: tool: remove unused JUnit imports
- kunit: tool: report executor errors when listing tests

Documentation updates:
- Documentation: kunit: Fix bad debugfs path
- Documentation: kunit: document --summary and --failed options
- Documentation: kunit: Fix KUNIT_DEFINE_ACTION_WRAPPER() argument order

----------------------------------------------------------------
Bartosz Golaszewski (1):
       kunit: configs: enable power sequencing kunit test cases in all_tests.config

Daniil Matus (1):
       kunit: tool: Preserve suite ancestry in JUnit test identities

Eugenio Zuccarelli (1):
       Documentation: kunit: document --summary and --failed options

Ian Rogers (1):
       kunit: fix uninitialized err and static suite kfree() when disabled

Jahan Zaib Ashraf Mir (1):
       kunit: tool: remove unused JUnit imports

Kees Cook (1):
       Documentation: kunit: Fix KUNIT_DEFINE_ACTION_WRAPPER() argument order

Mark Brown (8):
       firmware: cs_dsp: Run the wmfw payload error tests with invalid block types
       kunit: Add KUNIT_CASE_PARAM_UNIQUE() and KUNIT_CASE_PARAM_WITH_INIT_UNIQUE()
       firmware: cs_dsp: Give the control read/write KUnit cases distinct names
       firmware: cs_dsp: Give the control cache KUnit cases distinct names
       firmware: cs_dsp: Give the wmfw block error KUnit cases distinct names
       firmware: cs_dsp: Give the bin file KUnit cases distinct names
       ASoC: cs35l56: Give the speaker ID pad config KUnit cases distinct names
       ASoC: wm_adsp: Give the firmware search order KUnit cases distinct names

Nicolás Antinori (3):
       rust: kunit: add #[should_panic] support
       rust: kunit: allow same test name with different #[cfg(...)]
       rust: bitmap: kunit: uncomment owned_bitmap_out_of_bounds panic case

Simon Sudarushkin (1):
       kunit: tool: report executor errors when listing tests

Thomas Huth (1):
       Documentation: kunit: Fix bad debugfs path

Younes Akhouayri (1):
       rust: doctest: fix line numbers after crate-level attributes

  Documentation/dev-tools/kunit/run_manual.rst       |   2 +-
  Documentation/dev-tools/kunit/run_wrapper.rst      |   9 +
  Documentation/dev-tools/kunit/usage.rst            |  11 +-
  Documentation/rust/testing.rst                     |   8 +-
  drivers/firmware/cirrus/test/cs_dsp_test_bin.c     | 222 ++++++++++-----------
  .../cirrus/test/cs_dsp_test_control_cache.c        | 143 ++++++-------
  .../firmware/cirrus/test/cs_dsp_test_control_rw.c  |  50 ++---
  .../firmware/cirrus/test/cs_dsp_test_wmfw_error.c  |  72 ++++---
  drivers/of/overlay_test.c                          |   6 +-
  include/kunit/test.h                               |  50 ++++-
  lib/kunit/attributes.c                             |  18 ++
  lib/kunit/executor.c                               |  15 +-
  lib/kunit/kunit-test.c                             |  36 +++-
  lib/kunit/platform-test.c                          |   6 +-
  lib/kunit/string-stream-test.c                     |   9 +-
  lib/kunit/test.c                                   |  10 +-
  rust/kernel/bitmap.rs                              |  18 +-
  rust/kernel/kunit.rs                               |  54 +++++
  rust/kernel/lib.rs                                 |  43 +++-
  rust/macros/kunit.rs                               | 109 ++++++----
  scripts/rustdoc_test_gen.rs                        |  28 +++
  sound/soc/codecs/cs35l56-shared-test.c             |   8 +-
  sound/soc/codecs/wm_adsp_fw_find_test.c            |  24 +--
  tools/testing/kunit/configs/all_tests.config       |   2 +
  tools/testing/kunit/kunit.py                       |  57 ++++--
  tools/testing/kunit/kunit_junit.py                 |  11 +-
  tools/testing/kunit/kunit_tool_test.py             |  32 +++
  27 files changed, 712 insertions(+), 341 deletions(-)
----------------------------------------------------------------
--------------skNm202pQITxzGYUtYkIAXdM
Content-Type: text/x-patch; charset=UTF-8;
 name="linux_kselftest-kunit-7.5-rc1.diff"
Content-Disposition: attachment; filename="linux_kselftest-kunit-7.5-rc1.diff"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2LXRvb2xzL2t1bml0L3J1bl9tYW51YWwu
cnN0IGIvRG9jdW1lbnRhdGlvbi9kZXYtdG9vbHMva3VuaXQvcnVuX21hbnVhbC5yc3QKaW5k
ZXggOThlOGQ1YjI4ODA4Li41OWMzMzEzYTZkMTUgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRp
b24vZGV2LXRvb2xzL2t1bml0L3J1bl9tYW51YWwucnN0CisrKyBiL0RvY3VtZW50YXRpb24v
ZGV2LXRvb2xzL2t1bml0L3J1bl9tYW51YWwucnN0CkBAIC04Nyw3ICs4Nyw3IEBAIHRoZSBg
YC9zeXMva2VybmVsL2RlYnVnL2t1bml0Lzx0ZXN0X3N1aXRlPi9ydW5gYCBmaWxlOgogCiAu
LiBjb2RlLWJsb2NrIDo6IGJhc2gKIAotCWVjaG8gImFueSBzdHJpbmciID4gL3N5cy9rZXJu
ZWwvZGVidWdmcy9rdW5pdC88dGVzdF9zdWl0ZT4vcnVuCisJZWNobyAiYW55IHN0cmluZyIg
PiAvc3lzL2tlcm5lbC9kZWJ1Zy9rdW5pdC88dGVzdF9zdWl0ZT4vcnVuCiAKIEFzIGEgcmVz
dWx0LCB0aGUgdGVzdCBzdWl0ZSBydW5zIGFuZCB0aGUgcmVzdWx0cyBhcmUgcHJpbnRlZCB0
byB0aGUga2VybmVsCiBsb2cuCmRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rldi10b29s
cy9rdW5pdC9ydW5fd3JhcHBlci5yc3QgYi9Eb2N1bWVudGF0aW9uL2Rldi10b29scy9rdW5p
dC9ydW5fd3JhcHBlci5yc3QKaW5kZXggY2VjYzExMGEzMzk5Li45ZTBkODNkNzEwZmQgMTAw
NjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vZGV2LXRvb2xzL2t1bml0L3J1bl93cmFwcGVyLnJz
dAorKysgYi9Eb2N1bWVudGF0aW9uL2Rldi10b29scy9rdW5pdC9ydW5fd3JhcHBlci5yc3QK
QEAgLTMyNyw2ICszMjcsMTUgQEAgY29tbWFuZCBsaW5lIGFyZ3VtZW50czoKIC0gYGAtLWp1
bml0YGA6IElmIHNldCwgc3RvcmVzIHRoZSB0ZXN0IHJlc3VsdHMgaW4gSlVuaXQgWE1MIGZv
cm1hdCBhbmQgcHJpbnRzIHRvIGBzdGRvdXRgIG9yCiAgIHNhdmVzIHRvIGEgZmlsZSBpZiBh
IGZpbGVuYW1lIGlzIHNwZWNpZmllZC4KIAorLSBgYC0tc3VtbWFyeWBgOiBJZiBzZXQsIHBy
aW50cyBvbmx5IHRoZSBzdW1tYXJ5IG9mIHRoZSB0ZXN0IHJlc3VsdHMsCisgIGluY2x1ZGlu
ZyB0aGUgbnVtYmVyIG9mIHRlc3RzIHJ1biBhbmQgaG93IG1hbnkgZmFpbGVkLCByYXRoZXIg
dGhhbiB0aGUKKyAgcmVzdWx0IG9mIGV2ZXJ5IGluZGl2aWR1YWwgdGVzdC4gRG9lcyBub3Ro
aW5nIGlmIGBgLS1yYXdfb3V0cHV0YGAgaXMgc2V0LgorCistIGBgLS1mYWlsZWRgYDogSWYg
c2V0LCBwcmludHMgb25seSB0aGUgdGVzdHMgdGhhdCBmYWlsZWQgb3IgY3Jhc2hlZCwKKyAg
YWxvbmcgd2l0aCB0aGUgc3VtbWFyeSBsaW5lLCBvbmNlIGFsbCB0ZXN0cyBoYXZlIHJ1bi4g
UGFzc2VkIGFuZCBza2lwcGVkCisgIHRlc3RzIGFyZSBub3QgcHJpbnRlZCwgd2hpY2ggbWFr
ZXMgZmFpbHVyZXMgZWFzaWVyIHRvIHNwb3QgaW4gYSBsYXJnZQorICBydW4uIERvZXMgbm90
aGluZyBpZiBgYC0tcmF3X291dHB1dGBgIGlzIHNldC4KKwogLSBgYC0tZmlsdGVyYGA6IFNw
ZWNpZmllcyBmaWx0ZXJzIG9uIHRlc3QgYXR0cmlidXRlcywgZm9yIGV4YW1wbGUsIGBgc3Bl
ZWQhPXNsb3dgYC4KICAgTXVsdGlwbGUgZmlsdGVycyBjYW4gYmUgdXNlZCBieSB3cmFwcGlu
ZyBpbnB1dCBpbiBxdW90ZXMgYW5kIHNlcGFyYXRpbmcgZmlsdGVycwogICBieSBjb21tYXMu
IEV4YW1wbGU6IGBgLS1maWx0ZXIgInNwZWVkPnNsb3csIG1vZHVsZT1leGFtcGxlImBgLgpk
aWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXYtdG9vbHMva3VuaXQvdXNhZ2UucnN0IGIv
RG9jdW1lbnRhdGlvbi9kZXYtdG9vbHMva3VuaXQvdXNhZ2UucnN0CmluZGV4IDFjNzhkZmZm
OTRlOC4uZGUwY2NlNTg4ODYzIDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL2Rldi10b29s
cy9rdW5pdC91c2FnZS5yc3QKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXYtdG9vbHMva3VuaXQv
dXNhZ2UucnN0CkBAIC02NjIsNiArNjYyLDE1IEBAIEN1c3RvbSBQYXJhbWV0ZXIgR2VuZXJh
dG9yIEZ1bmN0aW9uOgogICAgWW91IGNhbiBwYXNzIHRoZSBnZW5lcmF0b3IgZnVuY3Rpb24g
dG8gdGhlIGBgS1VOSVRfQ0FTRV9QQVJBTWBgCiAgICBvciBgYEtVTklUX0NBU0VfUEFSQU1f
V0lUSF9JTklUYGAgbWFjcm9zLgogCisgICBUaGVzZSBtYWNyb3MgbmFtZSB0aGUgdGVzdCBj
YXNlIGFmdGVyIHRoZSB0ZXN0IGZ1bmN0aW9uLiBJZiB0aGUgc2FtZSB0ZXN0CisgICBmdW5j
dGlvbiBpcyBsaXN0ZWQgaW4gYSBzdWl0ZSB3aXRoIG1vcmUgdGhhbiBvbmUgZ2VuZXJhdG9y
IChvciwgZm9yCisgICBgYEtVTklUX0NBU0VfUEFSQU1fV0lUSF9JTklUYGAsIG1vcmUgdGhh
biBvbmUgYGBwYXJhbV9pbml0KClgYCBmdW5jdGlvbikKKyAgIHVzZSBgYEtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFYGAgb3IgYGBLVU5JVF9DQVNFX1BBUkFNX1dJVEhfSU5JVF9VTklRVUVg
YAorICAgaW5zdGVhZC4gVGhlc2UgYWxzbyBpbmNsdWRlIHRoZSBuYW1lIG9mIHRoZSBnZW5l
cmF0b3Igb3IgYGBwYXJhbV9pbml0KClgYAorICAgZnVuY3Rpb24gaW4gdGhlIHRlc3QgY2Fz
ZSBuYW1lLCBmb3IgZXhhbXBsZSBgYHNoYTFfdGVzdC1zaGExX2dlbl9wYXJhbXNgYCwKKyAg
IHNvIHRoYXQgZWFjaCBjYXNlIGhhcyBhIGRpc3RpbmN0IG5hbWUgd2hpY2ggY2FuIGJlIHNl
bGVjdGVkIHdpdGgKKyAgIGBga3VuaXQuZmlsdGVyX2dsb2I9YGAuCisKICAgIFRoZSBmdW5j
dGlvbiByZWNlaXZlcyB0aGUgcHJldmlvdXNseSBnZW5lcmF0ZWQgcGFyYW1ldGVyIGFzIHRo
ZSBgYHByZXZgYCBhcmd1bWVudAogICAgKHdoaWNoIGlzIGBgTlVMTGBgIG9uIHRoZSBmaXJz
dCBjYWxsKSBhbmQgY2FuIGFsc28gYWNjZXNzIHRoZSBwYXJhbWV0ZXJpemVkCiAgICB0ZXN0
IGNvbnRleHQgcGFzc2VkIGFzIHRoZSBgYHRlc3RgYCBhcmd1bWVudC4gS1VuaXQgY2FsbHMg
dGhpcyBmdW5jdGlvbgpAQCAtMTAyOCw3ICsxMDM3LDcgQEAgd2l0aCB0aGUgYGBLVU5JVF9E
RUZJTkVfQUNUSU9OX1dSQVBQRVIoKWBgIG1hY3JvLCBmb3IgZXhhbXBsZToKIAogLi4gY29k
ZS1ibG9jazo6IEMKIAotCUtVTklUX0RFRklORV9BQ1RJT05fV1JBUFBFUihkZXZpY2VfdW5y
ZWdpc3RlciwgZGV2aWNlX3VucmVnaXN0ZXJfd3JhcHBlciwgc3RydWN0IGRldmljZSAqKTsK
KwlLVU5JVF9ERUZJTkVfQUNUSU9OX1dSQVBQRVIoZGV2aWNlX3VucmVnaXN0ZXJfd3JhcHBl
ciwgZGV2aWNlX3VucmVnaXN0ZXIsIHN0cnVjdCBkZXZpY2UgKik7CiAJa3VuaXRfYWRkX2Fj
dGlvbih0ZXN0LCAmZGV2aWNlX3VucmVnaXN0ZXJfd3JhcHBlciwgJmRldik7CiAKIFlvdSBz
aG91bGQgZG8gdGhpcyBpbiBwcmVmZXJlbmNlIHRvIG1hbnVhbGx5IGNhc3RpbmcgdG8gdGhl
IGBga3VuaXRfYWN0aW9uX3RgYCB0eXBlLApkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9y
dXN0L3Rlc3RpbmcucnN0IGIvRG9jdW1lbnRhdGlvbi9ydXN0L3Rlc3RpbmcucnN0CmluZGV4
IDczMDQ2NTIzYTlhMi4uNmE4MmFjNTg4NWNlIDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9u
L3J1c3QvdGVzdGluZy5yc3QKKysrIGIvRG9jdW1lbnRhdGlvbi9ydXN0L3Rlc3RpbmcucnN0
CkBAIC0xNjksOCArMTY5LDE0IEBAIEFuZCBpZiB3ZSBydW4gaXQsIHRoZSBrZXJuZWwgbG9n
IHdvdWxkIGxvb2sgbGlrZTo6CiAJICAgIG9rIDEgdGVzdF9mCiAJb2sgMSBydXN0X2tlcm5l
bF9teW1vZAogCitUbyB0ZXN0IGNvZGUgcGF0aHMgdGhhdCBhcmUgZXhwZWN0ZWQgdG8gcHJv
ZHVjZSBhIFJ1c3QgcGFuaWMsIHRoZQorYGAjW3Nob3VsZF9wYW5pY11gYCBhdHRyaWJ1dGUg
Y2FuIGJlIHVzZWQuIFdoZW4gdGhpcyBhdHRyaWJ1dGUgaXMgdXNlZCwgdGVzdHMKK3RoYXQg
cHJvZHVjZSBhIHBhbmljIChlaXRoZXIgd2l0aCBgYHBhbmljIWBgIG9yIGFuIGBgYXNzZXJ0
IWBgKSB3aWxsIHBhc3MuCisKIExpa2UgZG9jdW1lbnRhdGlvbiB0ZXN0cywgdGhlIGBgYXNz
ZXJ0IWBgIGFuZCBgYGFzc2VydF9lcSFgYCBtYWNyb3MgYXJlIG1hcHBlZAotYmFjayB0byBL
VW5pdCBhbmQgZG8gbm90IHBhbmljLiBTaW1pbGFybHksIHRoZQorYmFjayB0byBLVW5pdCBh
bmQgZG8gbm90IHBhbmljLiBUaGUgZXhjZXB0aW9uIGlzIHRlc3RzIG1hcmtlZCB3aXRoCitg
YCNbc2hvdWxkX3BhbmljXWBgLCB3aGljaCB1c2UgdGhlIHN0YW5kYXJkIFJ1c3QgYGBhc3Nl
cnQhYGAvYGBhc3NlcnRfZXEhYGAKK21hY3JvcyBzbyB0aGF0IGZhaWxlZCBhc3NlcnRpb25z
IGFyZSBoYW5kbGVkIGJ5IHRoZSBwYW5pYyBsb2dpYy4gU2ltaWxhcmx5LCB0aGUKIGA/IDxo
dHRwczovL2RvYy5ydXN0LWxhbmcub3JnL3JlZmVyZW5jZS9leHByZXNzaW9ucy9vcGVyYXRv
ci1leHByLmh0bWwjdGhlLXF1ZXN0aW9uLW1hcmstb3BlcmF0b3I+YF8KIG9wZXJhdG9yIGlz
IHN1cHBvcnRlZCwgaS5lLiB0aGUgdGVzdCBmdW5jdGlvbnMgbWF5IHJldHVybiBlaXRoZXIg
bm90aGluZyAoaS5lLgogdGhlIHVuaXQgdHlwZSBgYCgpYGApIG9yIGBgUmVzdWx0YGAgKGku
ZS4gYW55IGBgUmVzdWx0PFQsIEU+YGApLiBGb3IgaW5zdGFuY2U6CmRpZmYgLS1naXQgYS9k
cml2ZXJzL2Zpcm13YXJlL2NpcnJ1cy90ZXN0L2NzX2RzcF90ZXN0X2Jpbi5jIGIvZHJpdmVy
cy9maXJtd2FyZS9jaXJydXMvdGVzdC9jc19kc3BfdGVzdF9iaW4uYwppbmRleCA2MzQxNjgz
OGY4NjUuLjQwYTgyNzEyMGQ2YyAxMDA2NDQKLS0tIGEvZHJpdmVycy9maXJtd2FyZS9jaXJy
dXMvdGVzdC9jc19kc3BfdGVzdF9iaW4uYworKysgYi9kcml2ZXJzL2Zpcm13YXJlL2NpcnJ1
cy90ZXN0L2NzX2RzcF90ZXN0X2Jpbi5jCkBAIC0yNjU0LDggKzI2NTQsOCBAQCBzdGF0aWMg
c3RydWN0IGt1bml0X2Nhc2UgY3NfZHNwX2Jpbl90ZXN0X2Nhc2VzX2hhbG9bXSA9IHsKIAlL
VU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9vbmVfbXVsdGl3b3JkLCB4X29yX3lfYW5kX29m
ZnNldF9nZW5fcGFyYW1zKSwKIAlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9tdWx0aV9v
bmV3b3JkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKIAlLVU5JVF9DQVNFX1BB
UkFNKGJpbl9wYXRjaF9tdWx0aV9vbmV3b3JkX3Vub3JkZXJlZCwgeF9vcl95X2FuZF9vZmZz
ZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25lX3dvcmRf
bXVsdGlwbGVfbWVtcywgb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0o
YmluX3BhdGNoX29uZV93b3JkX211bHRpcGxlX21lbXMsIGFsZ19nZW5fcGFyYW1zKSwKKwlL
VU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfbWVt
cywgb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9w
YXRjaF9vbmVfd29yZF9tdWx0aXBsZV9tZW1zLCBhbGdfZ2VuX3BhcmFtcyksCiAJS1VOSVRf
Q0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZF9zcGFyc2VfdW5vcmRlcmVkLCB4
X29yX3lfYW5kX2FsZ19nZW5fcGFyYW1zKSwKIAlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRj
aF9vbmVfd29yZF9tdWx0aXBsZV9hbGdzLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1z
KSwKIAlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9vbmVfd29yZF9tdWx0aXBsZV9hbGdz
X3Vub3JkZXJlZCwgeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCkBAIC0yNjg3LDgg
KzI2ODcsOCBAQCBzdGF0aWMgc3RydWN0IGt1bml0X2Nhc2UgY3NfZHNwX2Jpbl90ZXN0X2Nh
c2VzX2hhbG9bXSA9IHsKIAkJCSBwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFt
cyksCiAJS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVsdGlfb25lcGFja2VkX3Vub3Jk
ZXJlZCwKIAkJCSBwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VO
SVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVsdGlwbGVfbWVtcywgb2Zmc2V0
X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkX211
bHRpcGxlX21lbXMsIGFsZ19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFV
RShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVsdGlwbGVfbWVtcywgb2Zmc2V0X2dlbl9wYXJhbXMp
LAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8xX3BhY2tlZF9tdWx0aXBs
ZV9tZW1zLCBhbGdfZ2VuX3BhcmFtcyksCiAJS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hf
bXVsdGlfb25lcGFja2VkX3NwYXJzZV91bm9yZGVyZWQsCiAJCQkgcGFja2VkX3hfb3JfeV9h
bmRfYWxnX2dlbl9wYXJhbXMpLAogCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFj
a2VkX211bHRpcGxlX2FsZ3MsCkBAIC0yNzA1LDEwMyArMjcwNSwxMDAgQEAgc3RhdGljIHN0
cnVjdCBrdW5pdF9jYXNlIGNzX2RzcF9iaW5fdGVzdF9jYXNlc19oYWxvW10gPSB7CiAKIHN0
YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3BfYmluX3Rlc3RfY2FzZXNfaGFsb193bWRy
M1tdID0gewogCS8qIFVucGFja2VkIG1lbW9yeSAqLwotCUtVTklUX0NBU0VfUEFSQU0oYmlu
X3BhdGNoX29uZV93b3JkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5J
VF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9vbmVfbXVsdGl3b3JkLCB4X29yX3lfYW5kX29mZnNl
dF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9tdWx0aV9vbmV3
b3JkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFN
KGJpbl9wYXRjaF9tdWx0aV9vbmV3b3JkX3Vub3JkZXJlZCwgeF9vcl95X2FuZF9vZmZzZXRf
Z2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25lX3dvcmRfbXVs
dGlwbGVfbWVtcywgb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmlu
X3BhdGNoX29uZV93b3JkX211bHRpcGxlX21lbXMsIGFsZ19nZW5fcGFyYW1zKSwKLQlLVU5J
VF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9tdWx0aV9vbmV3b3JkX3NwYXJzZV91bm9yZGVyZWQs
IHhfb3JfeV9hbmRfYWxnX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3Bh
dGNoX29uZV93b3JkX211bHRpcGxlX2FsZ3MsIHhfb3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJh
bXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoX29uZV93b3JkX211bHRpcGxlX2Fs
Z3NfdW5vcmRlcmVkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX3dvcmQsIHhfb3JfeV9hbmRfb2Zmc2V0
X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9vbmVf
bXVsdGl3b3JkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNF
X1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZCwgeF9vcl95X2FuZF9vZmZz
ZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX211
bHRpX29uZXdvcmRfdW5vcmRlcmVkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwK
KwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVf
bWVtcywgb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJp
bl9wYXRjaF9vbmVfd29yZF9tdWx0aXBsZV9tZW1zLCBhbGdfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX211bHRpX29uZXdvcmRfc3BhcnNlX3Vu
b3JkZXJlZCwKKwkJCQl4X29yX3lfYW5kX2FsZ19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNF
X1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfYWxncywgeF9vcl95
X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmlu
X3BhdGNoX29uZV93b3JkX211bHRpcGxlX2FsZ3NfdW5vcmRlcmVkLAorCQkJCXhfb3JfeV9h
bmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAogCiAJLyogUGFja2VkIG1lbW9yeSB0ZXN0cyAqLwot
CUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkLAotCQkJIHBhY2tlZF94X29y
X3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRj
aF8xX3BhY2tlZF8xX3NpbmdsZV90cmFpbGluZywKLQkJCSBwYWNrZWRfeF9vcl95X2FuZF9v
ZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfMV9wYWNr
ZWRfMl9zaW5nbGVfdHJhaWxpbmcsCi0JCQkgcGFja2VkX3hfb3JfeV9hbmRfb2Zmc2V0X2dl
bl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkXzNfc2lu
Z2xlX3RyYWlsaW5nLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1z
KSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8xX3BhY2tlZF8yX3RyYWlsaW5nLAot
CQkJIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNF
X1BBUkFNKGJpbl9wYXRjaF8xX3BhY2tlZF8zX3RyYWlsaW5nLAotCQkJIHBhY2tlZF94X29y
X3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRj
aF8xX3NpbmdsZV9sZWFkaW5nXzFfcGFja2VkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX29m
ZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8yX3Npbmds
ZV9sZWFkaW5nXzFfcGFja2VkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5f
cGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8yX2xlYWRpbmdfMV9wYWNr
ZWQsCi0JCQkgcGFja2VkX3hfb3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklU
X0NBU0VfUEFSQU0oYmluX3BhdGNoXzNfc2luZ2xlX2xlYWRpbmdfMV9wYWNrZWQsCi0JCQkg
cGFja2VkX3hfb3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFS
QU0oYmluX3BhdGNoXzNfbGVhZGluZ18xX3BhY2tlZCwKLQkJCSBwYWNrZWRfeF9vcl95X2Fu
ZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVs
dGlfb25lcGFja2VkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1z
KSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9tdWx0aV9vbmVwYWNrZWRfdW5vcmRl
cmVkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5J
VF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8xX3BhY2tlZF9tdWx0aXBsZV9tZW1zLCBvZmZzZXRf
Z2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVs
dGlwbGVfbWVtcywgYWxnX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3Bh
dGNoX211bHRpX29uZXBhY2tlZF9zcGFyc2VfdW5vcmRlcmVkLAotCQkJIHBhY2tlZF94X29y
X3lfYW5kX2FsZ19nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8x
X3BhY2tlZF9tdWx0aXBsZV9hbGdzLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9n
ZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8xX3BhY2tlZF9tdWx0
aXBsZV9hbGdzX3Vub3JkZXJlZCwKLQkJCSBwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2Vu
X3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbWl4ZWRfcGFja2VkX3Vu
cGFja2VkX3JhbmRvbSwKLQkJCSBwYWNrZWRfeF9vcl95X2dlbl9wYXJhbXMpLAorCUtVTklU
X0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8xX3BhY2tlZCwgcGFja2VkX3hfb3JfeV9h
bmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9w
YXRjaF8xX3BhY2tlZF8xX3NpbmdsZV90cmFpbGluZywKKwkJCQlwYWNrZWRfeF9vcl95X2Fu
ZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3Bh
dGNoXzFfcGFja2VkXzJfc2luZ2xlX3RyYWlsaW5nLAorCQkJCXBhY2tlZF94X29yX3lfYW5k
X29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0
Y2hfMV9wYWNrZWRfM19zaW5nbGVfdHJhaWxpbmcsCisJCQkJcGFja2VkX3hfb3JfeV9hbmRf
b2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRj
aF8xX3BhY2tlZF8yX3RyYWlsaW5nLCBwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3Bh
cmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoXzFfcGFja2VkXzNf
dHJhaWxpbmcsIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMV9zaW5nbGVfbGVhZGluZ18xX3BhY2tl
ZCwKKwkJCQlwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRf
Q0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoXzJfc2luZ2xlX2xlYWRpbmdfMV9wYWNrZWQs
CisJCQkJcGFja2VkX3hfb3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NB
U0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8yX2xlYWRpbmdfMV9wYWNrZWQsIHBhY2tlZF94
X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFV
RShiaW5fcGF0Y2hfM19zaW5nbGVfbGVhZGluZ18xX3BhY2tlZCwKKwkJCQlwYWNrZWRfeF9v
cl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUo
YmluX3BhdGNoXzNfbGVhZGluZ18xX3BhY2tlZCwgcGFja2VkX3hfb3JfeV9hbmRfb2Zmc2V0
X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9tdWx0
aV9vbmVwYWNrZWQsIHBhY2tlZF94X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKKwlL
VU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfbXVsdGlfb25lcGFja2VkX3Vub3Jk
ZXJlZCwKKwkJCQlwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoXzFfcGFja2VkX211bHRpcGxlX21lbXMs
IG9mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0
Y2hfMV9wYWNrZWRfbXVsdGlwbGVfbWVtcywgYWxnX2dlbl9wYXJhbXMpLAorCUtVTklUX0NB
U0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9tdWx0aV9vbmVwYWNrZWRfc3BhcnNlX3Vub3Jk
ZXJlZCwKKwkJCQlwYWNrZWRfeF9vcl95X2FuZF9hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRf
Q0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoXzFfcGFja2VkX211bHRpcGxlX2FsZ3MsCisJ
CQkJcGFja2VkX3hfb3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8xX3BhY2tlZF9tdWx0aXBsZV9hbGdzX3Vub3JkZXJl
ZCwKKwkJCQlwYWNrZWRfeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRf
Q0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX21peGVkX3BhY2tlZF91bnBhY2tlZF9yYW5k
b20sIHBhY2tlZF94X29yX3lfZ2VuX3BhcmFtcyksCiAKIAkvKiBVbnBhY2tlZCBtZW1vcnkg
d2l0aCBsb25nLW9mZnNldCBibG9ja3MgKi8KLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRj
aF9vbmVfd29yZCwgeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5J
VF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9vbmVfbXVsdGl3b3JkLCB4X29yX3lfYW5kX2xvbmdf
b2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoX211bHRp
X29uZXdvcmQsIHhfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRf
Q0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZF91bm9yZGVyZWQsIHhfb3JfeV9h
bmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0
Y2hfb25lX3dvcmRfbXVsdGlwbGVfbWVtcywgbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0J
S1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfbWVtcywgYWxn
X2xvbmdfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVsdGlf
b25ld29yZF9zcGFyc2VfdW5vcmRlcmVkLCB4X29yX3lfYW5kX2FsZ19sb25nX2dlbl9wYXJh
bXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoX29uZV93b3JkX211bHRpcGxlX2Fs
Z3MsIHhfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9Q
QVJBTShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfYWxnc191bm9yZGVyZWQsCi0JCQkg
ICB4X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFS
QU1fVU5JUVVFKGJpbl9wYXRjaF9vbmVfd29yZCwgeF9vcl95X2FuZF9sb25nX29mZnNldF9n
ZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX211
bHRpd29yZCwgeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZCwgeF9vcl95X2FuZF9s
b25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5f
cGF0Y2hfbXVsdGlfb25ld29yZF91bm9yZGVyZWQsCisJCQkJeF9vcl95X2FuZF9sb25nX29m
ZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hf
b25lX3dvcmRfbXVsdGlwbGVfbWVtcywgbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX29uZV93b3JkX211bHRpcGxlX21lbXMs
IGFsZ19sb25nX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9w
YXRjaF9tdWx0aV9vbmV3b3JkX3NwYXJzZV91bm9yZGVyZWQsCisJCQkJeF9vcl95X2FuZF9h
bGdfbG9uZ19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0
Y2hfb25lX3dvcmRfbXVsdGlwbGVfYWxncywKKwkJCQl4X29yX3lfYW5kX2xvbmdfb2Zmc2V0
X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9vbmVf
d29yZF9tdWx0aXBsZV9hbGdzX3Vub3JkZXJlZCwKKwkJCQl4X29yX3lfYW5kX2xvbmdfb2Zm
c2V0X2dlbl9wYXJhbXMpLAogCiAJLyogUGFja2VkIG1lbW9yeSB0ZXN0cyB3aXRoIGxvbmcg
b2Zmc2V0IGJsb2NrcyAqLwotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2Vk
LAotCQkJIHBhY2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtV
TklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkXzFfc2luZ2xlX3RyYWlsaW5nLAot
CQkJIHBhY2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklU
X0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkXzJfc2luZ2xlX3RyYWlsaW5nLAotCQkJ
IHBhY2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NB
U0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkXzNfc2luZ2xlX3RyYWlsaW5nLAotCQkJIHBh
Y2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0Vf
UEFSQU0oYmluX3BhdGNoXzFfcGFja2VkXzJfdHJhaWxpbmcsCi0JCQkgcGFja2VkX3hfb3Jf
eV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5f
cGF0Y2hfMV9wYWNrZWRfM190cmFpbGluZywKLQkJCSBwYWNrZWRfeF9vcl95X2FuZF9sb25n
X29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF8xX3Np
bmdsZV9sZWFkaW5nXzFfcGFja2VkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX2xvbmdfb2Zm
c2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzJfc2luZ2xl
X2xlYWRpbmdfMV9wYWNrZWQsCi0JCQkgcGFja2VkX3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRf
Z2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfMl9sZWFkaW5nXzFf
cGFja2VkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMp
LAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzNfc2luZ2xlX2xlYWRpbmdfMV9wYWNr
ZWQsCi0JCQkgcGFja2VkX3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0J
S1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfM19sZWFkaW5nXzFfcGFja2VkLAotCQkJIHBh
Y2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0Vf
UEFSQU0oYmluX3BhdGNoX211bHRpX29uZXBhY2tlZCwKLQkJCSBwYWNrZWRfeF9vcl95X2Fu
ZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRj
aF9tdWx0aV9vbmVwYWNrZWRfdW5vcmRlcmVkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX2xv
bmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFf
cGFja2VkX211bHRpcGxlX21lbXMsIGxvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklU
X0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkX211bHRpcGxlX21lbXMsIGFsZ19sb25n
X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoX211bHRpX29uZXBh
Y2tlZF9zcGFyc2VfdW5vcmRlcmVkLAotCQkJIHBhY2tlZF94X29yX3lfYW5kX2FsZ19sb25n
X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoXzFfcGFja2VkX211
bHRpcGxlX2FsZ3MsCi0JCQkgcGFja2VkX3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3Bh
cmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVsdGlwbGVf
YWxnc191bm9yZGVyZWQsCi0JCQkgcGFja2VkX3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2Vu
X3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbWl4ZWRfcGFja2VkX3Vu
cGFja2VkX3JhbmRvbSwKLQkJCSBwYWNrZWRfeF9vcl95X2xvbmdfZ2VuX3BhcmFtcyksCisJ
S1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoXzFfcGFja2VkLCBwYWNrZWRfeF9v
cl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VO
SVFVRShiaW5fcGF0Y2hfMV9wYWNrZWRfMV9zaW5nbGVfdHJhaWxpbmcsCisJCQkJcGFja2Vk
X3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJB
TV9VTklRVUUoYmluX3BhdGNoXzFfcGFja2VkXzJfc2luZ2xlX3RyYWlsaW5nLAorCQkJCXBh
Y2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8xX3BhY2tlZF8zX3NpbmdsZV90cmFpbGluZywKKwkJ
CQlwYWNrZWRfeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMV9wYWNrZWRfMl90cmFpbGluZywKKwkJCQlw
YWNrZWRfeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNF
X1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMV9wYWNrZWRfM190cmFpbGluZywKKwkJCQlwYWNr
ZWRfeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BB
UkFNX1VOSVFVRShiaW5fcGF0Y2hfMV9zaW5nbGVfbGVhZGluZ18xX3BhY2tlZCwKKwkJCQlw
YWNrZWRfeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNF
X1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMl9zaW5nbGVfbGVhZGluZ18xX3BhY2tlZCwKKwkJ
CQlwYWNrZWRfeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMl9sZWFkaW5nXzFfcGFja2VkLAorCQkJCXBh
Y2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8zX3NpbmdsZV9sZWFkaW5nXzFfcGFja2VkLAorCQkJ
CXBhY2tlZF94X29yX3lfYW5kX2xvbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NB
U0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF8zX2xlYWRpbmdfMV9wYWNrZWQsCisJCQkJcGFj
a2VkX3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9Q
QVJBTV9VTklRVUUoYmluX3BhdGNoX211bHRpX29uZXBhY2tlZCwKKwkJCQlwYWNrZWRfeF9v
cl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VO
SVFVRShiaW5fcGF0Y2hfbXVsdGlfb25lcGFja2VkX3Vub3JkZXJlZCwKKwkJCQlwYWNrZWRf
eF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFN
X1VOSVFVRShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVsdGlwbGVfbWVtcywgbG9uZ19vZmZzZXRf
Z2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoXzFfcGFj
a2VkX211bHRpcGxlX21lbXMsIGFsZ19sb25nX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9tdWx0aV9vbmVwYWNrZWRfc3BhcnNlX3Vub3JkZXJl
ZCwKKwkJCQlwYWNrZWRfeF9vcl95X2FuZF9hbGdfbG9uZ19nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVsdGlwbGVfYWxncywK
KwkJCQlwYWNrZWRfeF9vcl95X2FuZF9sb25nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfMV9wYWNrZWRfbXVsdGlwbGVfYWxnc191
bm9yZGVyZWQsCisJCQkJcGFja2VkX3hfb3JfeV9hbmRfbG9uZ19vZmZzZXRfZ2VuX3BhcmFt
cyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX21peGVkX3BhY2tlZF91
bnBhY2tlZF9yYW5kb20sCisJCQkJcGFja2VkX3hfb3JfeV9sb25nX2dlbl9wYXJhbXMpLAog
CiAJS1VOSVRfQ0FTRShiaW5fcGF0Y2hfbmFtZV9hbmRfaW5mbyksCiAKQEAgLTI4MTAsMjYg
KzI4MDcsMjkgQEAgc3RhdGljIHN0cnVjdCBrdW5pdF9jYXNlIGNzX2RzcF9iaW5fdGVzdF9j
YXNlc19oYWxvX3dtZHIzW10gPSB7CiAKIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19k
c3BfYmluX3Rlc3RfY2FzZXNfYWRzcDJbXSA9IHsKIAkvKiBYTSBhbmQgWU0gKi8KLQlLVU5J
VF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9vbmVfd29yZCwgeF9vcl95X2FuZF9vZmZzZXRfZ2Vu
X3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25lX211bHRpd29yZCwg
eF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5f
cGF0Y2hfbXVsdGlfb25ld29yZCwgeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0J
S1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZF91bm9yZGVyZWQsIHhf
b3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3Bh
dGNoX211bHRpX29uZXdvcmRfc3BhcnNlX3Vub3JkZXJlZCwgeF9vcl95X2FuZF9hbGdfZ2Vu
X3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlw
bGVfYWxncywgeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9Q
QVJBTShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfYWxnc191bm9yZGVyZWQsIHhfb3Jf
eV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJp
bl9wYXRjaF9vbmVfd29yZCwgeF9vcl95X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX29uZV9tdWx0aXdvcmQsIHhfb3JfeV9h
bmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9w
YXRjaF9tdWx0aV9vbmV3b3JkLCB4X29yX3lfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKKwlL
VU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZF91bm9yZGVy
ZWQsIHhfb3JfeV9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1f
VU5JUVVFKGJpbl9wYXRjaF9tdWx0aV9vbmV3b3JkX3NwYXJzZV91bm9yZGVyZWQsCisJCQkJ
eF9vcl95X2FuZF9hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUo
YmluX3BhdGNoX29uZV93b3JkX211bHRpcGxlX2FsZ3MsIHhfb3JfeV9hbmRfb2Zmc2V0X2dl
bl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9vbmVfd29y
ZF9tdWx0aXBsZV9hbGdzX3Vub3JkZXJlZCwKKwkJCQl4X29yX3lfYW5kX29mZnNldF9nZW5f
cGFyYW1zKSwKIAogCS8qIFpNICovCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25l
X3dvcmQsIHpfYW5kX29mZnNldF9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGJp
bl9wYXRjaF9vbmVfbXVsdGl3b3JkLCB6X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VO
SVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZCwgel9hbmRfb2Zmc2V0X2dl
bl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oYmluX3BhdGNoX211bHRpX29uZXdvcmRf
dW5vcmRlcmVkLCB6X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJB
TShiaW5fcGF0Y2hfbXVsdGlfb25ld29yZF9zcGFyc2VfdW5vcmRlcmVkLCB6X2FuZF9hbGdf
Z2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShiaW5fcGF0Y2hfb25lX3dvcmRfbXVs
dGlwbGVfYWxncywgel9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFS
QU0oYmluX3BhdGNoX29uZV93b3JkX211bHRpcGxlX2FsZ3NfdW5vcmRlcmVkLCB6X2FuZF9v
ZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNo
X29uZV93b3JkLCB6X2FuZF9vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJB
TV9VTklRVUUoYmluX3BhdGNoX29uZV9tdWx0aXdvcmQsIHpfYW5kX29mZnNldF9nZW5fcGFy
YW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfbXVsdGlfb25ld29y
ZCwgel9hbmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVF
KGJpbl9wYXRjaF9tdWx0aV9vbmV3b3JkX3Vub3JkZXJlZCwgel9hbmRfb2Zmc2V0X2dlbl9w
YXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9wYXRjaF9tdWx0aV9vbmV3
b3JkX3NwYXJzZV91bm9yZGVyZWQsIHpfYW5kX2FsZ19nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfYWxncywgel9h
bmRfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGJpbl9w
YXRjaF9vbmVfd29yZF9tdWx0aXBsZV9hbGdzX3Vub3JkZXJlZCwKKwkJCQl6X2FuZF9vZmZz
ZXRfZ2VuX3BhcmFtcyksCiAKIAkvKiBPdGhlciAqLwotCUtVTklUX0NBU0VfUEFSQU0oYmlu
X3BhdGNoX29uZV93b3JkX211bHRpcGxlX21lbXMsIG9mZnNldF9nZW5fcGFyYW1zKSwKLQlL
VU5JVF9DQVNFX1BBUkFNKGJpbl9wYXRjaF9vbmVfd29yZF9tdWx0aXBsZV9tZW1zLCBhbGdf
Z2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoYmluX3BhdGNoX29uZV93
b3JkX211bHRpcGxlX21lbXMsIG9mZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BB
UkFNX1VOSVFVRShiaW5fcGF0Y2hfb25lX3dvcmRfbXVsdGlwbGVfbWVtcywgYWxnX2dlbl9w
YXJhbXMpLAogCiAJS1VOSVRfQ0FTRShiaW5fcGF0Y2hfbmFtZV9hbmRfaW5mbyksCiAKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZmlybXdhcmUvY2lycnVzL3Rlc3QvY3NfZHNwX3Rlc3RfY29u
dHJvbF9jYWNoZS5jIGIvZHJpdmVycy9maXJtd2FyZS9jaXJydXMvdGVzdC9jc19kc3BfdGVz
dF9jb250cm9sX2NhY2hlLmMKaW5kZXggYjAzY2Q3YzM3ZjZlLi4wYTA3MjA2M2RmYTcgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvZmlybXdhcmUvY2lycnVzL3Rlc3QvY3NfZHNwX3Rlc3RfY29u
dHJvbF9jYWNoZS5jCisrKyBiL2RyaXZlcnMvZmlybXdhcmUvY2lycnVzL3Rlc3QvY3NfZHNw
X3Rlc3RfY29udHJvbF9jYWNoZS5jCkBAIC0yOTg3LDEyICsyOTg3LDEyIEBAIEtVTklUX0FS
UkFZX1BBUkFNKGFsbF9wb3Bfbm9udm9sX3dyaXRlX29ubHlfbGVuZ3RoLAogCQkgIGNzX2Rz
cF9jdGxfYWxsX3BhcmFtX2Rlc2MpOwogCiBzdGF0aWMgc3RydWN0IGt1bml0X2Nhc2UgY3Nf
ZHNwX2N0bF9jYWNoZV90ZXN0X2Nhc2VzX3YxW10gPSB7Ci0JS1VOSVRfQ0FTRV9QQVJBTShj
c19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ19sZW5fZ2VuX3BhcmFtcyks
Ci0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3BfdmFy
eWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3Rs
X2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKLQlLVU5JVF9D
QVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF96X2dlbl9wYXJhbXMp
LAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV9pbml0LCBhbGxfcG9wX3Zh
cnlpbmdfYWxnX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9j
YWNoZV9pbml0LCBhbGxfcG9wX25vbnZvbF9yZWFkYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwK
KwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9w
b3BfdmFyeWluZ19sZW5fZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUo
Y3NfZHNwX2N0bF9jYWNoZV9pbml0LCBhbGxfcG9wX3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJh
bXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwg
YWxsX3BvcF92YXJ5aW5nX3h5X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5J
UVVFKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF96X2dlbl9wYXJhbXMpLAorCUtV
TklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF92
YXJ5aW5nX2FsZ19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19k
c3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3Bfbm9udm9sX3JlYWRhYmxlX2ZsYWdzX2dlbl9w
YXJhbXMpLAogCiAJS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXRfd3Jp
dGVfb25seSwKIAkJCSBhbGxfcG9wX25vbnZvbF93cml0ZV9vbmx5X2xlbmd0aF9nZW5fcGFy
YW1zKSwKQEAgLTMwMTksMjUgKzMwMTksMjUgQEAgc3RhdGljIHN0cnVjdCBrdW5pdF9jYXNl
IGNzX2RzcF9jdGxfY2FjaGVfdGVzdF9jYXNlc192MVtdID0gewogCUtVTklUX0NBU0VfUEFS
QU0oY3NfZHNwX2N0bF9jYWNoZV9yZWFkX3J1bm5pbmdfemVyb19mbGFncywKIAkJCSBhbGxf
cG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAogCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19k
c3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX2xlbl9nZW5fcGFy
YW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdo
LCBhbGxfcG9wX3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFS
QU0oY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2gsIGFsbF9wb3BfdmFyeWluZ194eV9n
ZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0
aHJvdWdoLCBhbGxfcG9wX3pfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19k
c3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX2FsZ19nZW5fcGFy
YW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdo
LCBhbGxfcG9wX25vbnZvbF93cml0ZWFibGVfZmxhZ3NfZ2VuX3BhcmFtcyksCi0KLQlLVU5J
VF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwK
LQkJCSBhbGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFS
QU0oY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAotCQkJIGFsbF9w
b3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19k
c3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaF91bmNoYW5nZWQsCi0JCQkgYWxsX3BvcF92YXJ5
aW5nX3h5X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNo
ZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAotCQkJIGFsbF9wb3Bfel9nZW5fcGFyYW1zKSwK
LQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hh
bmdlZCwKLQkJCSBhbGxfcG9wX3ZhcnlpbmdfYWxnX2dlbl9wYXJhbXMpLAotCUtVTklUX0NB
U0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAotCQkJ
IGFsbF9wb3Bfbm9udm9sX3dyaXRlYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3Bv
cF92YXJ5aW5nX2xlbl9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShj
c19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX29mZnNldF9n
ZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hl
X3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX3h5X2dlbl9wYXJhbXMpLAorCUtVTklU
X0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBhbGxf
cG9wX3pfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0
bF9jYWNoZV93cml0ZXRocm91Z2gsIGFsbF9wb3BfdmFyeWluZ19hbGdfZ2VuX3BhcmFtcyks
CisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91
Z2gsCisJCQkJYWxsX3BvcF9ub252b2xfd3JpdGVhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLAor
CisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91
Z2hfdW5jaGFuZ2VkLAorCQkJCWFsbF9wb3BfdmFyeWluZ19sZW5fZ2VuX3BhcmFtcyksCisJ
S1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hf
dW5jaGFuZ2VkLAorCQkJCWFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJ
S1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hf
dW5jaGFuZ2VkLAorCQkJCWFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaF91bmNo
YW5nZWQsIGFsbF9wb3Bfel9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFV
RShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaF91bmNoYW5nZWQsCisJCQkJYWxsX3Bv
cF92YXJ5aW5nX2FsZ19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShj
c19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaF91bmNoYW5nZWQsCisJCQkJYWxsX3BvcF9u
b252b2xfd3JpdGVhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLAogCiAJS1VOSVRfQ0FTRV9QQVJB
TShjc19kc3BfY3RsX2NhY2hlX3dyaXRlX3VuY2hhbmdlZF9ub3Rfc3RhcnRlZCwKIAkJCSBh
bGxfcG9wX25vbnZvbF93cml0ZWFibGVfZmxhZ3NfZ2VuX3BhcmFtcyksCkBAIC0zMDc1LDEy
ICszMDc1LDEyIEBAIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3BfY3RsX2NhY2hl
X3Rlc3RfY2FzZXNfdjFbXSA9IHsKIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3Bf
Y3RsX2NhY2hlX3Rlc3RfY2FzZXNfdjJbXSA9IHsKIAlLVU5JVF9DQVNFKGNzX2RzcF9jdGxf
djJfY2FjaGVfYWxsb2MpLAogCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hl
X2luaXQsIGFsbF9wb3BfdmFyeWluZ19sZW5fZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9Q
QVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2Vu
X3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFs
bF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2Rz
cF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF96X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0Vf
UEFSQU0oY3NfZHNwX2N0bF9jYWNoZV9pbml0LCBhbGxfcG9wX3ZhcnlpbmdfYWxnX2dlbl9w
YXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV9pbml0LCBhbGxf
cG9wX25vbnZvbF9yZWFkYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BB
UkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ19sZW5f
Z2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNo
ZV9pbml0LCBhbGxfcG9wX3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NB
U0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF92YXJ5aW5n
X3h5X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxf
Y2FjaGVfaW5pdCwgYWxsX3BvcF96X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1f
VU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF92YXJ5aW5nX2FsZ19nZW5f
cGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX2lu
aXQsIGFsbF9wb3Bfbm9udm9sX3JlYWRhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLAogCiAJS1VO
SVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXRfd3JpdGVfb25seSwKIAkJCSBh
bGxfcG9wX25vbnZvbF93cml0ZV9vbmx5X2xlbmd0aF9nZW5fcGFyYW1zKSwKQEAgLTMxMDgs
MjUgKzMxMDgsMjUgQEAgc3RhdGljIHN0cnVjdCBrdW5pdF9jYXNlIGNzX2RzcF9jdGxfY2Fj
aGVfdGVzdF9jYXNlc192MltdID0gewogCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9j
YWNoZV9yZWFkX3J1bm5pbmdfemVyb19mbGFncywKIAkJCSBhbGxfcG9wX3ZhcnlpbmdfbGVu
X2dlbl9wYXJhbXMpLAogCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX3dy
aXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX2xlbl9nZW5fcGFyYW1zKSwKLQlLVU5JVF9D
QVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBhbGxfcG9wX3Zhcnlp
bmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9j
YWNoZV93cml0ZXRocm91Z2gsIGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKLQlL
VU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBhbGxfcG9w
X3pfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX3dy
aXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX2FsZ19nZW5fcGFyYW1zKSwKLQlLVU5JVF9D
QVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBhbGxfcG9wX25vbnZv
bF93cml0ZWFibGVfZmxhZ3NfZ2VuX3BhcmFtcyksCi0KLQlLVU5JVF9DQVNFX1BBUkFNKGNz
X2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwKLQkJCSBhbGxfcG9wX3Zh
cnlpbmdfbGVuX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9j
YWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAotCQkJIGFsbF9wb3BfdmFyeWluZ19vZmZz
ZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX3dy
aXRldGhyb3VnaF91bmNoYW5nZWQsCi0JCQkgYWxsX3BvcF92YXJ5aW5nX3h5X2dlbl9wYXJh
bXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hf
dW5jaGFuZ2VkLAotCQkJIGFsbF9wb3Bfel9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BB
UkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwKLQkJCSBhbGxf
cG9wX3ZhcnlpbmdfYWxnX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNw
X2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAotCQkJIGFsbF9wb3Bfbm9udm9s
X3dyaXRlYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFV
RShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX2xlbl9n
ZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hl
X3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX29mZnNldF9nZW5fcGFyYW1zKSwKKwlL
VU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwg
YWxsX3BvcF92YXJ5aW5nX3h5X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5J
UVVFKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBhbGxfcG9wX3pfZ2VuX3BhcmFt
cyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRo
cm91Z2gsIGFsbF9wb3BfdmFyeWluZ19hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9Q
QVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2gsCisJCQkJYWxsX3Bv
cF9ub252b2xfd3JpdGVhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLAorCisJS1VOSVRfQ0FTRV9Q
QVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAor
CQkJCWFsbF9wb3BfdmFyeWluZ19sZW5fZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJB
TV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAorCQkJ
CWFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJB
TV9VTklRVUUoY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAorCQkJ
CWFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VO
SVFVRShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaF91bmNoYW5nZWQsIGFsbF9wb3Bf
el9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2Nh
Y2hlX3dyaXRldGhyb3VnaF91bmNoYW5nZWQsCisJCQkJYWxsX3BvcF92YXJ5aW5nX2FsZ19n
ZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hl
X3dyaXRldGhyb3VnaF91bmNoYW5nZWQsCisJCQkJYWxsX3BvcF9ub252b2xfd3JpdGVhYmxl
X2ZsYWdzX2dlbl9wYXJhbXMpLAogCiAJS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2Nh
Y2hlX3dyaXRlX3VuY2hhbmdlZF9ub3Rfc3RhcnRlZCwKIAkJCSBhbGxfcG9wX25vbnZvbF93
cml0ZWFibGVfZmxhZ3NfZ2VuX3BhcmFtcyksCkBAIC0zMTY0LDExICszMTY0LDExIEBAIHN0
YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3BfY3RsX2NhY2hlX3Rlc3RfY2FzZXNfdjJb
XSA9IHsKIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3BfY3RsX2NhY2hlX3Rlc3Rf
Y2FzZXNfdjNbXSA9IHsKIAlLVU5JVF9DQVNFKGNzX2RzcF9jdGxfdjJfY2FjaGVfYWxsb2Mp
LAogCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3Bf
dmFyeWluZ19sZW5fZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3Rs
X2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VO
SVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ194
eV9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfaW5p
dCwgYWxsX3BvcF92YXJ5aW5nX2FsZ19nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFN
KGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF9ub252b2xfcmVhZGFibGVfZmxhZ3Nf
Z2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9jYWNo
ZV9pbml0LCBhbGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfaW5pdCwgYWxsX3BvcF92YXJ5aW5nX29m
ZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3Rs
X2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX2luaXQsIGFsbF9wb3BfdmFyeWlu
Z19hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0
bF9jYWNoZV9pbml0LCBhbGxfcG9wX25vbnZvbF9yZWFkYWJsZV9mbGFnc19nZW5fcGFyYW1z
KSwKIAogCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV9pbml0X3dyaXRlX29u
bHksCiAJCQkgYWxsX3BvcF9ub252b2xfd3JpdGVfb25seV9sZW5ndGhfZ2VuX3BhcmFtcyks
CkBAIC0zMTk0LDIyICszMTk0LDIzIEBAIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19k
c3BfY3RsX2NhY2hlX3Rlc3RfY2FzZXNfdjNbXSA9IHsKIAlLVU5JVF9DQVNFX1BBUkFNKGNz
X2RzcF9jdGxfY2FjaGVfcmVhZF9ydW5uaW5nLAogCQkJIGFsbF9wb3Bfbm9udm9sX3JlYWRh
YmxlX25vbnplcm9fZmxhZ3NfZ2VuX3BhcmFtcyksCiAKLQlLVU5JVF9DQVNFX1BBUkFNKGNz
X2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBhbGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9w
YXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91
Z2gsIGFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9Q
QVJBTShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX3h5
X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV93cml0
ZXRocm91Z2gsIGFsbF9wb3BfdmFyeWluZ19hbGdfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FT
RV9QQVJBTShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF9ub252b2xf
d3JpdGVhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLAotCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19k
c3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaF91bmNoYW5nZWQsCi0JCQkgYWxsX3BvcF92YXJ5
aW5nX2xlbl9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2Fj
aGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwKLQkJCSBhbGxfcG9wX3Zhcnlpbmdfb2Zmc2V0
X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV93cml0
ZXRocm91Z2hfdW5jaGFuZ2VkLAotCQkJIGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1z
KSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3Vu
Y2hhbmdlZCwKLQkJCSBhbGxfcG9wX3ZhcnlpbmdfYWxnX2dlbl9wYXJhbXMpLAotCUtVTklU
X0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAot
CQkJIGFsbF9wb3Bfbm9udm9sX3dyaXRlYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxs
X3BvcF92YXJ5aW5nX2xlbl9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFV
RShjc19kc3BfY3RsX2NhY2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX29mZnNl
dF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX2Nh
Y2hlX3dyaXRldGhyb3VnaCwgYWxsX3BvcF92YXJ5aW5nX3h5X2dlbl9wYXJhbXMpLAorCUtV
TklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLCBh
bGxfcG9wX3ZhcnlpbmdfYWxnX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5J
UVVFKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoLAorCQkJCWFsbF9wb3Bfbm9udm9s
X3dyaXRlYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKKworCUtVTklUX0NBU0VfUEFSQU1fVU5J
UVVFKGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwKKwkJCQlhbGxf
cG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVF
KGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwKKwkJCQlhbGxfcG9w
X3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVF
KGNzX2RzcF9jdGxfY2FjaGVfd3JpdGV0aHJvdWdoX3VuY2hhbmdlZCwKKwkJCQlhbGxfcG9w
X3ZhcnlpbmdfeHlfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3Nf
ZHNwX2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAorCQkJCWFsbF9wb3BfdmFy
eWluZ19hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNw
X2N0bF9jYWNoZV93cml0ZXRocm91Z2hfdW5jaGFuZ2VkLAorCQkJCWFsbF9wb3Bfbm9udm9s
X3dyaXRlYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKIAogCUtVTklUX0NBU0VfUEFSQU0oY3Nf
ZHNwX2N0bF9jYWNoZV93cml0ZV91bmNoYW5nZWRfbm90X3N0YXJ0ZWQsCiAJCQkgYWxsX3Bv
cF9ub252b2xfd3JpdGVhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLApkaWZmIC0tZ2l0IGEvZHJp
dmVycy9maXJtd2FyZS9jaXJydXMvdGVzdC9jc19kc3BfdGVzdF9jb250cm9sX3J3LmMgYi9k
cml2ZXJzL2Zpcm13YXJlL2NpcnJ1cy90ZXN0L2NzX2RzcF90ZXN0X2NvbnRyb2xfcncuYwpp
bmRleCBkODAwZjE2M2IwOTkuLjA4NWExY2I5MjkxMiAxMDA2NDQKLS0tIGEvZHJpdmVycy9m
aXJtd2FyZS9jaXJydXMvdGVzdC9jc19kc3BfdGVzdF9jb250cm9sX3J3LmMKKysrIGIvZHJp
dmVycy9maXJtd2FyZS9jaXJydXMvdGVzdC9jc19kc3BfdGVzdF9jb250cm9sX3J3LmMKQEAg
LTI0ODMsMTkgKzI0ODMsMjAgQEAgS1VOSVRfQVJSQVlfUEFSQU0oYWxsX3BvcF92b2xhdGls
ZV93cml0ZWFibGVfZmxhZ3MsCiAJCSAgY3NfZHNwX2N0bF9hbGxfcGFyYW1fZGVzYyk7CiAK
IHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3BfY3RsX3J3X3Rlc3RfY2FzZXNfYWRz
cFtdID0gewotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBh
bGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3Nf
ZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9wX3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJh
bXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxf
cG9wX3ZhcnlpbmdfeHlfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3Bf
Y3RsX3dyaXRlX3J1bm5pbmcsIGFsbF9wb3Bfel9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNF
X1BBUkFNKGNzX2RzcF9jdGxfd3JpdGVfcnVubmluZywgYWxsX3BvcF92YXJ5aW5nX2FsZ19n
ZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfd3JpdGVfcnVubmlu
ZywgYWxsX3BvcF93cml0ZWFibGVfZmxhZ3NfZ2VuX3BhcmFtcyksCi0KLQlLVU5JVF9DQVNF
X1BBUkFNKGNzX2RzcF9jdGxfcmVhZF92b2xhdGlsZV9ydW5uaW5nLCBhbGxfcG9wX3Zhcnlp
bmdfbGVuX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF9yZWFk
X3ZvbGF0aWxlX3J1bm5pbmcsIGFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyks
Ci0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX3JlYWRfdm9sYXRpbGVfcnVubmluZywg
YWxsX3BvcF92YXJ5aW5nX3h5X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3Nf
ZHNwX2N0bF9yZWFkX3ZvbGF0aWxlX3J1bm5pbmcsIGFsbF9wb3Bfel9nZW5fcGFyYW1zKSwK
LQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfcmVhZF92b2xhdGlsZV9ydW5uaW5nLAot
CQkJIGFsbF9wb3Bfdm9sYXRpbGVfcmVhZGFibGVfZmxhZ3NfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9w
X3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNz
X2RzcF9jdGxfd3JpdGVfcnVubmluZywgYWxsX3BvcF92YXJ5aW5nX29mZnNldF9nZW5fcGFy
YW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX3dyaXRlX3J1bm5p
bmcsIGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFN
X1VOSVFVRShjc19kc3BfY3RsX3dyaXRlX3J1bm5pbmcsIGFsbF9wb3Bfel9nZW5fcGFyYW1z
KSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX3dyaXRlX3J1bm5pbmcs
IGFsbF9wb3BfdmFyeWluZ19hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9V
TklRVUUoY3NfZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9wX3dyaXRlYWJsZV9mbGFn
c19nZW5fcGFyYW1zKSwKKworCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxf
cmVhZF92b2xhdGlsZV9ydW5uaW5nLCBhbGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMp
LAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfcmVhZF92b2xhdGlsZV9y
dW5uaW5nLAorCQkJCWFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF9yZWFkX3ZvbGF0aWxlX3J1bm5pbmcs
IGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VO
SVFVRShjc19kc3BfY3RsX3JlYWRfdm9sYXRpbGVfcnVubmluZywgYWxsX3BvcF96X2dlbl9w
YXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfcmVhZF92b2xh
dGlsZV9ydW5uaW5nLAorCQkJCWFsbF9wb3Bfdm9sYXRpbGVfcmVhZGFibGVfZmxhZ3NfZ2Vu
X3BhcmFtcyksCiAKIAlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfcmVhZF92b2xhdGls
ZV9ub3Rfc3RhcnRlZCwKIAkJCSBhbGxfcG9wX3ZvbGF0aWxlX3JlYWRhYmxlX2ZsYWdzX2dl
bl9wYXJhbXMpLApAQCAtMjU1OSwxNyArMjU2MCwxOCBAQCBzdGF0aWMgc3RydWN0IGt1bml0
X2Nhc2UgY3NfZHNwX2N0bF9yd190ZXN0X2Nhc2VzX2Fkc3BbXSA9IHsKIH07CiAKIHN0YXRp
YyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3BfY3RsX3J3X3Rlc3RfY2FzZXNfaGFsb1tdID0g
ewotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9w
X3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0
bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9wX3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAot
CUtVTklUX0NBU0VfUEFSQU0oY3NfZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9wX3Zh
cnlpbmdfeHlfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX3dy
aXRlX3J1bm5pbmcsIGFsbF9wb3BfdmFyeWluZ19hbGdfZ2VuX3BhcmFtcyksCi0JS1VOSVRf
Q0FTRV9QQVJBTShjc19kc3BfY3RsX3dyaXRlX3J1bm5pbmcsIGFsbF9wb3Bfd3JpdGVhYmxl
X2ZsYWdzX2dlbl9wYXJhbXMpLAotCi0JS1VOSVRfQ0FTRV9QQVJBTShjc19kc3BfY3RsX3Jl
YWRfdm9sYXRpbGVfcnVubmluZywgYWxsX3BvcF92YXJ5aW5nX2xlbl9nZW5fcGFyYW1zKSwK
LQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfcmVhZF92b2xhdGlsZV9ydW5uaW5nLCBh
bGxfcG9wX3Zhcnlpbmdfb2Zmc2V0X2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0o
Y3NfZHNwX2N0bF9yZWFkX3ZvbGF0aWxlX3J1bm5pbmcsIGFsbF9wb3BfdmFyeWluZ194eV9n
ZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKGNzX2RzcF9jdGxfcmVhZF92b2xhdGls
ZV9ydW5uaW5nLAotCQkJIGFsbF9wb3Bfdm9sYXRpbGVfcmVhZGFibGVfZmxhZ3NfZ2VuX3Bh
cmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3NfZHNwX2N0bF93cml0ZV9ydW5u
aW5nLCBhbGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFS
QU1fVU5JUVVFKGNzX2RzcF9jdGxfd3JpdGVfcnVubmluZywgYWxsX3BvcF92YXJ5aW5nX29m
ZnNldF9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3Rs
X3dyaXRlX3J1bm5pbmcsIGFsbF9wb3BfdmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRShjc19kc3BfY3RsX3dyaXRlX3J1bm5pbmcsIGFsbF9wb3Bf
dmFyeWluZ19hbGdfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3Nf
ZHNwX2N0bF93cml0ZV9ydW5uaW5nLCBhbGxfcG9wX3dyaXRlYWJsZV9mbGFnc19nZW5fcGFy
YW1zKSwKKworCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfcmVhZF92b2xh
dGlsZV9ydW5uaW5nLCBhbGxfcG9wX3ZhcnlpbmdfbGVuX2dlbl9wYXJhbXMpLAorCUtVTklU
X0NBU0VfUEFSQU1fVU5JUVVFKGNzX2RzcF9jdGxfcmVhZF92b2xhdGlsZV9ydW5uaW5nLAor
CQkJCWFsbF9wb3BfdmFyeWluZ19vZmZzZXRfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9Q
QVJBTV9VTklRVUUoY3NfZHNwX2N0bF9yZWFkX3ZvbGF0aWxlX3J1bm5pbmcsIGFsbF9wb3Bf
dmFyeWluZ194eV9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRShjc19k
c3BfY3RsX3JlYWRfdm9sYXRpbGVfcnVubmluZywKKwkJCQlhbGxfcG9wX3ZvbGF0aWxlX3Jl
YWRhYmxlX2ZsYWdzX2dlbl9wYXJhbXMpLAogCiAJS1VOSVRfQ0FTRV9QQVJBTShjc19kc3Bf
Y3RsX3JlYWRfdm9sYXRpbGVfbm90X3N0YXJ0ZWQsCiAJCQkgYWxsX3BvcF92b2xhdGlsZV9y
ZWFkYWJsZV9mbGFnc19nZW5fcGFyYW1zKSwKZGlmZiAtLWdpdCBhL2RyaXZlcnMvZmlybXdh
cmUvY2lycnVzL3Rlc3QvY3NfZHNwX3Rlc3Rfd21md19lcnJvci5jIGIvZHJpdmVycy9maXJt
d2FyZS9jaXJydXMvdGVzdC9jc19kc3BfdGVzdF93bWZ3X2Vycm9yLmMKaW5kZXggZTdiZjVk
YzQ3NGY1Li40NGY5YzhkNzEzMjYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZmlybXdhcmUvY2ly
cnVzL3Rlc3QvY3NfZHNwX3Rlc3Rfd21md19lcnJvci5jCisrKyBiL2RyaXZlcnMvZmlybXdh
cmUvY2lycnVzL3Rlc3QvY3NfZHNwX3Rlc3Rfd21md19lcnJvci5jCkBAIC0xMjE5LDEyICsx
MjE5LDE4IEBAIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSBjc19kc3Bfd21md19lcnJfdGVz
dF9jYXNlc192MFtdID0gewogCUtVTklUX0NBU0Uod21md19lcnJfYmFkX2hlYWRlcl9sZW5n
dGgpLAogCUtVTklUX0NBU0Uod21md19lcnJfYmFkX2NvcmVfdHlwZSksCiAKLQlLVU5JVF9D
QVNFX1BBUkFNKHdtZndfdG9vX3Nob3J0X2Zvcl9ibG9ja19oZWFkZXIsIHdtZndfdmFsaWRf
YmxvY2tfdHlwZXNfYWRzcDJfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3
X3Rvb19zaG9ydF9mb3JfYmxvY2tfaGVhZGVyLCB3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNf
Z2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxv
Y2tfcGF5bG9hZCwgd21md192YWxpZF9ibG9ja190eXBlc19hZHNwMl9nZW5fcGFyYW1zKSwK
LQlLVU5JVF9DQVNFX1BBUkFNKHdtZndfdG9vX3Nob3J0X2Zvcl9ibG9ja19oZWFkZXIsIHdt
ZndfaW52YWxpZF9ibG9ja190eXBlc19nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFN
KHdtZndfYmxvY2tfcGF5bG9hZF9sZW5fZ2FyYmFnZSwgd21md192YWxpZF9ibG9ja190eXBl
c19hZHNwMl9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKHdtZndfdG9vX3Nob3J0
X2Zvcl9ibG9ja19oZWFkZXIsIHdtZndfaW52YWxpZF9ibG9ja190eXBlc19nZW5fcGFyYW1z
KSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tf
aGVhZGVyLAorCQkJCXdtZndfdmFsaWRfYmxvY2tfdHlwZXNfYWRzcDJfZ2VuX3BhcmFtcyks
CisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUod21md190b29fc2hvcnRfZm9yX2Jsb2NrX2hl
YWRlciwKKwkJCQl3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFtcyksCisJS1VO
SVRfQ0FTRV9QQVJBTV9VTklRVUUod21md190b29fc2hvcnRfZm9yX2Jsb2NrX3BheWxvYWQs
CisJCQkJd21md192YWxpZF9ibG9ja190eXBlc19hZHNwMl9nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfcGF5bG9hZCwK
KwkJCQl3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FT
RV9QQVJBTV9VTklRVUUod21md19ibG9ja19wYXlsb2FkX2xlbl9nYXJiYWdlLAorCQkJCXdt
ZndfdmFsaWRfYmxvY2tfdHlwZXNfYWRzcDJfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9Q
QVJBTV9VTklRVUUod21md19ibG9ja19wYXlsb2FkX2xlbl9nYXJiYWdlLAorCQkJCXdtZndf
aW52YWxpZF9ibG9ja190eXBlc19nZW5fcGFyYW1zKSwKIAogCXsgfSAvKiB0ZXJtaW5hdG9y
ICovCiB9OwpAQCAtMTIzNiwxMiArMTI0MiwxOCBAQCBzdGF0aWMgc3RydWN0IGt1bml0X2Nh
c2UgY3NfZHNwX3dtZndfZXJyX3Rlc3RfY2FzZXNfdjFbXSA9IHsKIAlLVU5JVF9DQVNFKHdt
ZndfZXJyX2JhZF9oZWFkZXJfbGVuZ3RoKSwKIAlLVU5JVF9DQVNFKHdtZndfZXJyX2JhZF9j
b3JlX3R5cGUpLAogCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxv
Y2tfaGVhZGVyLCB3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVzX2Fkc3AyX2dlbl9wYXJhbXMpLAot
CUtVTklUX0NBU0VfUEFSQU0od21md190b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwgd21m
d19pbnZhbGlkX2Jsb2NrX3R5cGVzX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0o
d21md190b29fc2hvcnRfZm9yX2Jsb2NrX3BheWxvYWQsIHdtZndfdmFsaWRfYmxvY2tfdHlw
ZXNfYWRzcDJfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3X3Rvb19zaG9y
dF9mb3JfYmxvY2tfaGVhZGVyLCB3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFt
cyksCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3X2Jsb2NrX3BheWxvYWRfbGVuX2dhcmJhZ2Us
IHdtZndfdmFsaWRfYmxvY2tfdHlwZXNfYWRzcDJfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FT
RV9QQVJBTSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfaGVhZGVyLCB3bWZ3X2ludmFsaWRf
YmxvY2tfdHlwZXNfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUod21m
d190b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwKKwkJCQl3bWZ3X3ZhbGlkX2Jsb2NrX3R5
cGVzX2Fkc3AyX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndf
dG9vX3Nob3J0X2Zvcl9ibG9ja19oZWFkZXIsCisJCQkJd21md19pbnZhbGlkX2Jsb2NrX3R5
cGVzX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfdG9vX3No
b3J0X2Zvcl9ibG9ja19wYXlsb2FkLAorCQkJCXdtZndfdmFsaWRfYmxvY2tfdHlwZXNfYWRz
cDJfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUod21md190b29fc2hv
cnRfZm9yX2Jsb2NrX3BheWxvYWQsCisJCQkJd21md19pbnZhbGlkX2Jsb2NrX3R5cGVzX2dl
bl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfYmxvY2tfcGF5bG9h
ZF9sZW5fZ2FyYmFnZSwKKwkJCQl3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVzX2Fkc3AyX2dlbl9w
YXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfYmxvY2tfcGF5bG9hZF9s
ZW5fZ2FyYmFnZSwKKwkJCQl3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFtcyks
CiAKIAlLVU5JVF9DQVNFKHdtZndfdG9vX3Nob3J0X2Zvcl9hbGdfaGVhZGVyKSwKIAlLVU5J
VF9DQVNFKHdtZndfdjFfYWxnX25hbWVfdW50ZXJtaW5hdGVkKSwKQEAgLTEyNTgsMTIgKzEy
NzAsMTggQEAgc3RhdGljIHN0cnVjdCBrdW5pdF9jYXNlIGNzX2RzcF93bWZ3X2Vycl90ZXN0
X2Nhc2VzX3YyW10gPSB7CiAJS1VOSVRfQ0FTRSh3bWZ3X2Vycl9iYWRfaGVhZGVyX2xlbmd0
aCksCiAJS1VOSVRfQ0FTRSh3bWZ3X2Vycl9iYWRfY29yZV90eXBlKSwKIAotCUtVTklUX0NB
U0VfUEFSQU0od21md190b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwgd21md192YWxpZF9i
bG9ja190eXBlc19hZHNwMl9nZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKHdtZndf
dG9vX3Nob3J0X2Zvcl9ibG9ja19oZWFkZXIsIHdtZndfaW52YWxpZF9ibG9ja190eXBlc19n
ZW5fcGFyYW1zKSwKLQlLVU5JVF9DQVNFX1BBUkFNKHdtZndfdG9vX3Nob3J0X2Zvcl9ibG9j
a19wYXlsb2FkLCB3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVzX2Fkc3AyX2dlbl9wYXJhbXMpLAot
CUtVTklUX0NBU0VfUEFSQU0od21md190b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwgd21m
d19pbnZhbGlkX2Jsb2NrX3R5cGVzX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0o
d21md19ibG9ja19wYXlsb2FkX2xlbl9nYXJiYWdlLCB3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVz
X2Fkc3AyX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0od21md190b29fc2hvcnRf
Zm9yX2Jsb2NrX2hlYWRlciwgd21md19pbnZhbGlkX2Jsb2NrX3R5cGVzX2dlbl9wYXJhbXMp
LAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfdG9vX3Nob3J0X2Zvcl9ibG9ja19o
ZWFkZXIsCisJCQkJd21md192YWxpZF9ibG9ja190eXBlc19hZHNwMl9nZW5fcGFyYW1zKSwK
KwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfaGVh
ZGVyLAorCQkJCXdtZndfaW52YWxpZF9ibG9ja190eXBlc19nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfcGF5bG9hZCwK
KwkJCQl3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVzX2Fkc3AyX2dlbl9wYXJhbXMpLAorCUtVTklU
X0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfdG9vX3Nob3J0X2Zvcl9ibG9ja19wYXlsb2FkLAor
CQkJCXdtZndfaW52YWxpZF9ibG9ja190eXBlc19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNF
X1BBUkFNX1VOSVFVRSh3bWZ3X2Jsb2NrX3BheWxvYWRfbGVuX2dhcmJhZ2UsCisJCQkJd21m
d192YWxpZF9ibG9ja190eXBlc19hZHNwMl9nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BB
UkFNX1VOSVFVRSh3bWZ3X2Jsb2NrX3BheWxvYWRfbGVuX2dhcmJhZ2UsCisJCQkJd21md19p
bnZhbGlkX2Jsb2NrX3R5cGVzX2dlbl9wYXJhbXMpLAogCiAJS1VOSVRfQ0FTRSh3bWZ3X3Rv
b19zaG9ydF9mb3JfYWxnX2hlYWRlciksCiAJS1VOSVRfQ0FTRSh3bWZ3X3YyX2FsZ19uYW1l
X2V4Y2VlZHNfYmxvY2spLApAQCAtMTI4NCwxMiArMTMwMiwxOCBAQCBzdGF0aWMgc3RydWN0
IGt1bml0X2Nhc2UgY3NfZHNwX3dtZndfZXJyX3Rlc3RfY2FzZXNfdjNbXSA9IHsKIAlLVU5J
VF9DQVNFKHdtZndfZXJyX2JhZF9oZWFkZXJfbGVuZ3RoKSwKIAlLVU5JVF9DQVNFKHdtZndf
ZXJyX2JhZF9jb3JlX3R5cGUpLAogCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3X3Rvb19zaG9y
dF9mb3JfYmxvY2tfaGVhZGVyLCB3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVzX2hhbG9fZ2VuX3Bh
cmFtcyksCi0JS1VOSVRfQ0FTRV9QQVJBTSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfaGVh
ZGVyLCB3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFtcyksCi0JS1VOSVRfQ0FT
RV9QQVJBTSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfcGF5bG9hZCwgd21md192YWxpZF9i
bG9ja190eXBlc19oYWxvX2dlbl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0od21md190
b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwgd21md19pbnZhbGlkX2Jsb2NrX3R5cGVzX2dl
bl9wYXJhbXMpLAotCUtVTklUX0NBU0VfUEFSQU0od21md19ibG9ja19wYXlsb2FkX2xlbl9n
YXJiYWdlLCB3bWZ3X3ZhbGlkX2Jsb2NrX3R5cGVzX2hhbG9fZ2VuX3BhcmFtcyksCi0JS1VO
SVRfQ0FTRV9QQVJBTSh3bWZ3X3Rvb19zaG9ydF9mb3JfYmxvY2tfaGVhZGVyLCB3bWZ3X2lu
dmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklR
VUUod21md190b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwKKwkJCQl3bWZ3X3ZhbGlkX2Js
b2NrX3R5cGVzX2hhbG9fZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUo
d21md190b29fc2hvcnRfZm9yX2Jsb2NrX2hlYWRlciwKKwkJCQl3bWZ3X2ludmFsaWRfYmxv
Y2tfdHlwZXNfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUod21md190
b29fc2hvcnRfZm9yX2Jsb2NrX3BheWxvYWQsCisJCQkJd21md192YWxpZF9ibG9ja190eXBl
c19oYWxvX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfdG9v
X3Nob3J0X2Zvcl9ibG9ja19wYXlsb2FkLAorCQkJCXdtZndfaW52YWxpZF9ibG9ja190eXBl
c19nZW5fcGFyYW1zKSwKKwlLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRSh3bWZ3X2Jsb2NrX3Bh
eWxvYWRfbGVuX2dhcmJhZ2UsCisJCQkJd21md192YWxpZF9ibG9ja190eXBlc19oYWxvX2dl
bl9wYXJhbXMpLAorCUtVTklUX0NBU0VfUEFSQU1fVU5JUVVFKHdtZndfYmxvY2tfcGF5bG9h
ZF9sZW5fZ2FyYmFnZSwKKwkJCQl3bWZ3X2ludmFsaWRfYmxvY2tfdHlwZXNfZ2VuX3BhcmFt
cyksCiAKIAlLVU5JVF9DQVNFKHdtZndfdG9vX3Nob3J0X2Zvcl9hbGdfaGVhZGVyKSwKIAlL
VU5JVF9DQVNFKHdtZndfdjJfYWxnX25hbWVfZXhjZWVkc19ibG9jayksCmRpZmYgLS1naXQg
YS9kcml2ZXJzL29mL292ZXJsYXlfdGVzdC5jIGIvZHJpdmVycy9vZi9vdmVybGF5X3Rlc3Qu
YwppbmRleCBjNzg3NTI0YzVhODguLjU1ZGYzMmVhMWU1YiAxMDA2NDQKLS0tIGEvZHJpdmVy
cy9vZi9vdmVybGF5X3Rlc3QuYworKysgYi9kcml2ZXJzL29mL292ZXJsYXlfdGVzdC5jCkBA
IC02Myw2ICs2MywxMCBAQCBzdGF0aWMgdm9pZCBvZl9vdmVybGF5X2FwcGx5X2t1bml0X2Ns
ZWFudXAoc3RydWN0IGt1bml0ICp0ZXN0KQogCXN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBk
ZXY7CiAJc3RydWN0IGRldmljZSAqZGV2OwogCXN0cnVjdCBkZXZpY2Vfbm9kZSAqbnA7CisJ
c3RydWN0IGt1bml0X2F0dHJpYnV0ZXMgYXR0ciA9IHsKKwkJLnNwZWVkID0gS1VOSVRfU1BF
RURfTk9STUFMLAorCQkucnVzdF9zaG91bGRfcGFuaWMgPSBmYWxzZSwKKwl9OwogCiAJb2Zf
cm9vdF9rdW5pdF9za2lwKHRlc3QpOwogCWlmICghSVNfRU5BQkxFRChDT05GSUdfT0ZfT1ZF
UkxBWSkpCkBAIC03MCw3ICs3NCw3IEBAIHN0YXRpYyB2b2lkIG9mX292ZXJsYXlfYXBwbHlf
a3VuaXRfY2xlYW51cChzdHJ1Y3Qga3VuaXQgKnRlc3QpCiAJaWYgKCFJU19FTkFCTEVEKENP
TkZJR19PRl9FQVJMWV9GTEFUVFJFRSkpCiAJCWt1bml0X3NraXAodGVzdCwgInJlcXVpcmVz
IENPTkZJR19PRl9FQVJMWV9GTEFUVFJFRSBmb3Igcm9vdCBub2RlIik7CiAKLQlrdW5pdF9p
bml0X3Rlc3QoJmZha2UsICJmYWtlIHRlc3QiLCBOVUxMKTsKKwlrdW5pdF9pbml0X3Rlc3Qo
JmZha2UsICJmYWtlIHRlc3QiLCBOVUxMLCAmYXR0cik7CiAJS1VOSVRfQVNTRVJUX0VRKHRl
c3QsIGZha2Uuc3RhdHVzLCBLVU5JVF9TVUNDRVNTKTsKIAogCUtVTklUX0FTU0VSVF9FUSh0
ZXN0LCAwLApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9rdW5pdC90ZXN0LmggYi9pbmNsdWRlL2t1
bml0L3Rlc3QuaAppbmRleCAzMWQ1NDk1NzhmOGUuLmRhY2M4ZjJjYjQ3MiAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9rdW5pdC90ZXN0LmgKKysrIGIvaW5jbHVkZS9rdW5pdC90ZXN0LmgKQEAg
LTgzLDYgKzgzLDcgQEAgZW51bSBrdW5pdF9zcGVlZCB7CiAvKiBIb2xkcyBhdHRyaWJ1dGVz
IGZvciBlYWNoIHRlc3QgY2FzZSBhbmQgc3VpdGUgKi8KIHN0cnVjdCBrdW5pdF9hdHRyaWJ1
dGVzIHsKIAllbnVtIGt1bml0X3NwZWVkIHNwZWVkOworCWJvb2wgcnVzdF9zaG91bGRfcGFu
aWM7CiB9OwogCiAvKioKQEAgLTIwOSw2ICsyMTAsMjQgQEAgc3RhdGljIGlubGluZSBjaGFy
ICprdW5pdF9zdGF0dXNfdG9fb2tfbm90X29rKGVudW0ga3VuaXRfc3RhdHVzIHN0YXR1cykK
IAkJeyAucnVuX2Nhc2UgPSB0ZXN0X25hbWUsIC5uYW1lID0gI3Rlc3RfbmFtZSwJXAogCQkg
IC5nZW5lcmF0ZV9wYXJhbXMgPSBnZW5fcGFyYW1zLCAubW9kdWxlX25hbWUgPSBLQlVJTERf
TU9ETkFNRX0KIAorLyoqCisgKiBLVU5JVF9DQVNFX1BBUkFNX1VOSVFVRSAtIEEgaGVscGVy
IGZvciBjcmVhdGluZyBhIHBhcmFtZXRlcml6ZWQgJnN0cnVjdAorICoga3VuaXRfY2FzZSBu
YW1lZCBhZnRlciBib3RoIHRoZSB0ZXN0IGFuZCBpdHMgcGFyYW1ldGVyIGdlbmVyYXRvcgor
ICoKKyAqIEB0ZXN0X25hbWU6IGEgcmVmZXJlbmNlIHRvIGEgdGVzdCBjYXNlIGZ1bmN0aW9u
LgorICogQGdlbl9wYXJhbXM6IGEgcmVmZXJlbmNlIHRvIGEgcGFyYW1ldGVyIGdlbmVyYXRv
ciBmdW5jdGlvbi4KKyAqCisgKiBJZGVudGljYWwgdG8gS1VOSVRfQ0FTRV9QQVJBTSgpIGV4
Y2VwdCB0aGF0IHRoZSBjYXNlIGlzIG5hbWVkCisgKiAidGVzdF9uYW1lLWdlbl9wYXJhbXMi
IHJhdGhlciB0aGFuICJ0ZXN0X25hbWUiLiBVc2UgdGhpcyB3aGVuIHRoZSBzYW1lCisgKiB0
ZXN0IGZ1bmN0aW9uIGlzIGxpc3RlZCBpbiBhIHN1aXRlIHdpdGggbW9yZSB0aGFuIG9uZSBw
YXJhbWV0ZXIgZ2VuZXJhdG9yLAorICogd2hlcmUgS1VOSVRfQ0FTRV9QQVJBTSgpIHdvdWxk
IGdpdmUgZXZlcnkgaW5zdGFuY2UgdGhlIHNhbWUgbmFtZS4gVGVzdAorICogbmFtZXMgbXVz
dCBiZSB1bmlxdWUgd2l0aGluIGEgc3VpdGUgZm9yIHRoZSByZXN1bHRzIHRvIGJlIHVuYW1i
aWd1b3VzIGFuZAorICogZm9yIGZpbHRlcnMgc3VjaCBhcyBrdW5pdC5maWx0ZXJfZ2xvYj0g
dG8gYmUgYWJsZSB0byBzZWxlY3QgYSBzaW5nbGUgY2FzZS4KKyAqLworI2RlZmluZSBLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRSh0ZXN0X25hbWUsIGdlbl9wYXJhbXMpCQkJCVwKKwkJeyAu
cnVuX2Nhc2UgPSB0ZXN0X25hbWUsIC5uYW1lID0gI3Rlc3RfbmFtZSAiLSIgI2dlbl9wYXJh
bXMsCVwKKwkJICAuZ2VuZXJhdGVfcGFyYW1zID0gZ2VuX3BhcmFtcywgLm1vZHVsZV9uYW1l
ID0gS0JVSUxEX01PRE5BTUV9CisKIC8qKgogICogS1VOSVRfQ0FTRV9QQVJBTV9BVFRSIC0g
QSBoZWxwZXIgZm9yIGNyZWF0aW5nIGEgcGFyYW1ldGVyaXplZCAmc3RydWN0CiAgKiBrdW5p
dF9jYXNlIHdpdGggYXR0cmlidXRlcwpAQCAtMjQ4LDYgKzI2NywyOSBAQCBzdGF0aWMgaW5s
aW5lIGNoYXIgKmt1bml0X3N0YXR1c190b19va19ub3Rfb2soZW51bSBrdW5pdF9zdGF0dXMg
c3RhdHVzKQogCQkgIC5wYXJhbV9pbml0ID0gaW5pdCwgLnBhcmFtX2V4aXQgPSBleGl0LAkJ
CVwKIAkJICAubW9kdWxlX25hbWUgPSBLQlVJTERfTU9ETkFNRX0KIAorLyoqCisgKiBLVU5J
VF9DQVNFX1BBUkFNX1dJVEhfSU5JVF9VTklRVUUgLSBEZWZpbmUgYSBwYXJhbWV0ZXJpemVk
IEtVbml0IHRlc3QgY2FzZQorICogd2l0aCBjdXN0b20gcGFyYW1faW5pdCgpIGFuZCBwYXJh
bV9leGl0KCkgZnVuY3Rpb25zLCBuYW1lZCBhZnRlciBib3RoIHRoZQorICogdGVzdCBhbmQg
aXRzIHBhcmFtX2luaXQoKSBmdW5jdGlvbi4KKyAqIEB0ZXN0X25hbWU6IFRoZSBmdW5jdGlv
biBpbXBsZW1lbnRpbmcgdGhlIHRlc3QgY2FzZS4KKyAqIEBnZW5fcGFyYW1zOiBUaGUgZnVu
Y3Rpb24gdG8gZ2VuZXJhdGUgcGFyYW1ldGVycyBmb3IgdGhlIHRlc3QgY2FzZS4KKyAqIEBp
bml0OiBBIHJlZmVyZW5jZSB0byB0aGUgcGFyYW1faW5pdCgpIGZ1bmN0aW9uIHRvIHJ1biBi
ZWZvcmUgYSBwYXJhbWV0ZXJpemVkIHRlc3QuCisgKiBAZXhpdDogQSByZWZlcmVuY2UgdG8g
dGhlIHBhcmFtX2V4aXQoKSBmdW5jdGlvbiB0byBydW4gYWZ0ZXIgYSBwYXJhbWV0ZXJpemVk
IHRlc3QuCisgKgorICogSWRlbnRpY2FsIHRvIEtVTklUX0NBU0VfUEFSQU1fV0lUSF9JTklU
KCkgZXhjZXB0IHRoYXQgdGhlIGNhc2UgaXMgbmFtZWQKKyAqICJ0ZXN0X25hbWUtaW5pdCIg
cmF0aGVyIHRoYW4gInRlc3RfbmFtZSIuIFVzZSB0aGlzIHdoZW4gdGhlIHNhbWUgdGVzdAor
ICogZnVuY3Rpb24gaXMgbGlzdGVkIGluIGEgc3VpdGUgd2l0aCBtb3JlIHRoYW4gb25lIHBh
cmFtX2luaXQoKSBmdW5jdGlvbiwKKyAqIHdoZXJlIEtVTklUX0NBU0VfUEFSQU1fV0lUSF9J
TklUKCkgd291bGQgZ2l2ZSBldmVyeSBpbnN0YW5jZSB0aGUgc2FtZQorICogbmFtZS4gVGhl
IHBhcmFtX2luaXQoKSBmdW5jdGlvbiBpcyB1c2VkIHJhdGhlciB0aGFuIHRoZSBnZW5lcmF0
b3Igc2luY2UKKyAqIHRlc3RzIHJlZ2lzdGVyaW5nIHBhcmFtZXRlciBhcnJheXMgaW4gcGFy
YW1faW5pdCgpIGFsbCBzaGFyZSB0aGUgZ2VuZXJpYworICoga3VuaXRfYXJyYXlfZ2VuX3Bh
cmFtcygpIGdlbmVyYXRvci4KKyAqLworI2RlZmluZSBLVU5JVF9DQVNFX1BBUkFNX1dJVEhf
SU5JVF9VTklRVUUodGVzdF9uYW1lLCBnZW5fcGFyYW1zLCBpbml0LCBleGl0KQlcCisJCXsg
LnJ1bl9jYXNlID0gdGVzdF9uYW1lLCAubmFtZSA9ICN0ZXN0X25hbWUgIi0iICNpbml0LAkJ
XAorCQkgIC5nZW5lcmF0ZV9wYXJhbXMgPSBnZW5fcGFyYW1zLAkJCQlcCisJCSAgLnBhcmFt
X2luaXQgPSBpbml0LCAucGFyYW1fZXhpdCA9IGV4aXQsCQkJXAorCQkgIC5tb2R1bGVfbmFt
ZSA9IEtCVUlMRF9NT0ROQU1FfQorCiAvKioKICAqIHN0cnVjdCBrdW5pdF9zdWl0ZSAtIGRl
c2NyaWJlcyBhIHJlbGF0ZWQgY29sbGVjdGlvbiBvZiAmc3RydWN0IGt1bml0X2Nhc2UKICAq
CkBAIC0zNTUsNiArMzk3LDkgQEAgc3RydWN0IGt1bml0IHsKIAljaGFyIHN0YXR1c19jb21t
ZW50W0tVTklUX1NUQVRVU19DT01NRU5UX1NJWkVdOwogCS8qIFNhdmVzIHRoZSBsYXN0IHNl
ZW4gdGVzdC4gVXNlZnVsIHRvIGhlbHAgd2l0aCBmYXVsdHMuICovCiAJc3RydWN0IGt1bml0
X2xvYyBsYXN0X3NlZW47CisKKwkvKiBUaGUgYXR0cmlidXRlcyBhc3NvY2lhdGVkIHdpdGgg
dGhlIHRlc3QgKi8KKwlzdHJ1Y3Qga3VuaXRfYXR0cmlidXRlcyAqYXR0cjsKIH07CiAKIHN0
YXRpYyBpbmxpbmUgdm9pZCBrdW5pdF9zZXRfZmFpbHVyZShzdHJ1Y3Qga3VuaXQgKnRlc3Qp
CkBAIC0zNjksNyArNDE0LDEwIEBAIGNvbnN0IGNoYXIgKmt1bml0X2ZpbHRlcl9nbG9iKHZv
aWQpOwogY2hhciAqa3VuaXRfZmlsdGVyKHZvaWQpOwogY2hhciAqa3VuaXRfZmlsdGVyX2Fj
dGlvbih2b2lkKTsKIAotdm9pZCBrdW5pdF9pbml0X3Rlc3Qoc3RydWN0IGt1bml0ICp0ZXN0
LCBjb25zdCBjaGFyICpuYW1lLCBzdHJ1Y3Qgc3RyaW5nX3N0cmVhbSAqbG9nKTsKK3ZvaWQg
a3VuaXRfaW5pdF90ZXN0KHN0cnVjdCBrdW5pdCAqdGVzdCwKKwkJICAgICBjb25zdCBjaGFy
ICpuYW1lLAorCQkgICAgIHN0cnVjdCBzdHJpbmdfc3RyZWFtICpsb2csCisJCSAgICAgc3Ry
dWN0IGt1bml0X2F0dHJpYnV0ZXMgKmF0dHIpOwogCiBpbnQga3VuaXRfcnVuX3Rlc3RzKHN0
cnVjdCBrdW5pdF9zdWl0ZSAqc3VpdGUpOwogCmRpZmYgLS1naXQgYS9saWIva3VuaXQvYXR0
cmlidXRlcy5jIGIvbGliL2t1bml0L2F0dHJpYnV0ZXMuYwppbmRleCA2ZDdhNTNhZjk0YTku
LjhhOWRjNTI2YjNjYiAxMDA2NDQKLS0tIGEvbGliL2t1bml0L2F0dHJpYnV0ZXMuYworKysg
Yi9saWIva3VuaXQvYXR0cmlidXRlcy5jCkBAIC0yNDYsNiArMjQ2LDE2IEBAIHN0YXRpYyB2
b2lkICphdHRyX2lzX2luaXRfZ2V0KHZvaWQgKnRlc3Rfb3Jfc3VpdGUsIGJvb2wgaXNfdGVz
dCkKIAkJcmV0dXJuICgodm9pZCAqKSBzdWl0ZS0+aXNfaW5pdCk7CiB9CiAKK3N0YXRpYyB2
b2lkICphdHRyX3J1c3Rfc2hvdWxkX3BhbmljX2dldCh2b2lkICp0ZXN0X29yX3N1aXRlLCBi
b29sIGlzX3Rlc3QpCit7CisJc3RydWN0IGt1bml0X2Nhc2UgKnRlc3QgPSBpc190ZXN0ID8g
dGVzdF9vcl9zdWl0ZSA6IE5VTEw7CisKKwlpZiAodGVzdCkKKwkJcmV0dXJuICgodm9pZCAq
KSB0ZXN0LT5hdHRyLnJ1c3Rfc2hvdWxkX3BhbmljKTsKKwllbHNlCisJCXJldHVybiAoKHZv
aWQgKikgTlVMTCk7Cit9CisKIC8qIExpc3Qgb2YgYWxsIFRlc3QgQXR0cmlidXRlcyAqLwog
CiBzdGF0aWMgc3RydWN0IGt1bml0X2F0dHIga3VuaXRfYXR0cl9saXN0W10gPSB7CkBAIC0y
NzIsNiArMjgyLDE0IEBAIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfYXR0ciBrdW5pdF9hdHRyX2xp
c3RbXSA9IHsKIAkJLmZpbHRlciA9IGF0dHJfYm9vbF9maWx0ZXIsCiAJCS5hdHRyX2RlZmF1
bHQgPSAodm9pZCAqKWZhbHNlLAogCQkucHJpbnQgPSBQUklOVF9TVUlURSwKKwl9LAorCXsK
KwkJLm5hbWUgPSAicnVzdF9zaG91bGRfcGFuaWMiLAorCQkuZ2V0X2F0dHIgPSBhdHRyX3J1
c3Rfc2hvdWxkX3BhbmljX2dldCwKKwkJLnRvX3N0cmluZyA9IGF0dHJfYm9vbF90b19zdHJp
bmcsCisJCS5maWx0ZXIgPSBhdHRyX2Jvb2xfZmlsdGVyLAorCQkuYXR0cl9kZWZhdWx0ID0g
KHZvaWQgKilmYWxzZSwKKwkJLnByaW50ID0gUFJJTlRfTkVWRVIsCiAJfQogfTsKIApkaWZm
IC0tZ2l0IGEvbGliL2t1bml0L2V4ZWN1dG9yLmMgYi9saWIva3VuaXQvZXhlY3V0b3IuYwpp
bmRleCBjNzk4YTAyNDcwZDguLjU1MjVmNGRhMGJjOSAxMDA2NDQKLS0tIGEvbGliL2t1bml0
L2V4ZWN1dG9yLmMKKysrIGIvbGliL2t1bml0L2V4ZWN1dG9yLmMKQEAgLTE4OSw4ICsxODks
MTEgQEAga3VuaXRfZmlsdGVyX3N1aXRlcyhjb25zdCBzdHJ1Y3Qga3VuaXRfc3VpdGVfc2V0
ICpzdWl0ZV9zZXQsCiAKIAljb25zdCBzaXplX3QgbWF4ID0gc3VpdGVfc2V0LT5lbmQgLSBz
dWl0ZV9zZXQtPnN0YXJ0OwogCisJKmVyciA9IDA7CisKIAljb3B5ID0ga3phbGxvY19vYmpz
KCpjb3B5LCBtYXgpOwogCWlmICghY29weSkgeyAvKiB3b24ndCBiZSBhYmxlIHRvIHJ1biBh
bnl0aGluZywgcmV0dXJuIGFuIGVtcHR5IHNldCAqLworCQkqZXJyID0gLUVOT01FTTsKIAkJ
cmV0dXJuIGZpbHRlcmVkOwogCX0KIAljb3B5X3N0YXJ0ID0gY29weTsKQEAgLTM4Miw3ICsz
ODUsMTIgQEAgdm9pZCBrdW5pdF9ydW5fYWxsX3Rlc3RzKHZvaWQpCiAJCV9fa3VuaXRfc3Vp
dGVzX3N0YXJ0LCBfX2t1bml0X3N1aXRlc19lbmQsCiAJfTsKIAlzaXplX3QgaW5pdF9udW1f
c3VpdGVzID0gaW5pdF9zdWl0ZV9zZXQuZW5kIC0gaW5pdF9zdWl0ZV9zZXQuc3RhcnQ7Ci0J
aW50IGVycjsKKwlpbnQgZXJyID0gMDsKKworCWlmICgha3VuaXRfZW5hYmxlZCgpKSB7CisJ
CXByX2luZm8oImt1bml0OiBkaXNhYmxlZFxuIik7CisJCWdvdG8gb3V0OworCX0KIAogCWlm
IChpbml0X251bV9zdWl0ZXMgPiAwKSB7CiAJCXN1aXRlX3NldCA9IGt1bml0X21lcmdlX3N1
aXRlX3NldHMoaW5pdF9zdWl0ZV9zZXQsIG5vcm1hbF9zdWl0ZV9zZXQpOwpAQCAtMzkxLDEx
ICszOTksNiBAQCB2b2lkIGt1bml0X3J1bl9hbGxfdGVzdHModm9pZCkKIAl9IGVsc2UKIAkJ
c3VpdGVfc2V0ID0gbm9ybWFsX3N1aXRlX3NldDsKIAotCWlmICgha3VuaXRfZW5hYmxlZCgp
KSB7Ci0JCXByX2luZm8oImt1bml0OiBkaXNhYmxlZFxuIik7Ci0JCWdvdG8gZnJlZV9vdXQ7
Ci0JfQotCiAJaWYgKGZpbHRlcl9nbG9iX3BhcmFtIHx8IGZpbHRlcl9wYXJhbSkgewogCQlm
aWx0ZXJlZF9zdWl0ZV9zZXQgPSBrdW5pdF9maWx0ZXJfc3VpdGVzKCZzdWl0ZV9zZXQsIGZp
bHRlcl9nbG9iX3BhcmFtLAogCQkJCWZpbHRlcl9wYXJhbSwgZmlsdGVyX2FjdGlvbl9wYXJh
bSwgJmVycik7CmRpZmYgLS1naXQgYS9saWIva3VuaXQva3VuaXQtdGVzdC5jIGIvbGliL2t1
bml0L2t1bml0LXRlc3QuYwppbmRleCAxMjZlMzA4NzlkYWQuLmUyMjE5ZTFlMzc1MCAxMDA2
NDQKLS0tIGEvbGliL2t1bml0L2t1bml0LXRlc3QuYworKysgYi9saWIva3VuaXQva3VuaXQt
dGVzdC5jCkBAIC0xODYsNyArMTg2LDcgQEAgc3RhdGljIHZvaWQga3VuaXRfcmVzb3VyY2Vf
dGVzdF9pbml0X3Jlc291cmNlcyhzdHJ1Y3Qga3VuaXQgKnRlc3QpCiB7CiAJc3RydWN0IGt1
bml0X3Rlc3RfcmVzb3VyY2VfY29udGV4dCAqY3R4ID0gdGVzdC0+cHJpdjsKIAotCWt1bml0
X2luaXRfdGVzdCgmY3R4LT50ZXN0LCAidGVzdGluZ190ZXN0X2luaXRfdGVzdCIsIE5VTEwp
OworCWt1bml0X2luaXRfdGVzdCgmY3R4LT50ZXN0LCAidGVzdGluZ190ZXN0X2luaXRfdGVz
dCIsIE5VTEwsIGN0eC0+dGVzdC5hdHRyKTsKIAogCUtVTklUX0VYUEVDVF9UUlVFKHRlc3Qs
IGxpc3RfZW1wdHkoJmN0eC0+dGVzdC5yZXNvdXJjZXMpKTsKIH0KQEAgLTUzOSwxMiArNTM5
LDE5IEBAIHN0YXRpYyB2b2lkIGt1bml0X3Jlc291cmNlX3Rlc3RfYWN0aW9uX29yZGVyaW5n
KHN0cnVjdCBrdW5pdCAqdGVzdCkKIHN0YXRpYyBpbnQga3VuaXRfcmVzb3VyY2VfdGVzdF9p
bml0KHN0cnVjdCBrdW5pdCAqdGVzdCkKIHsKIAlzdHJ1Y3Qga3VuaXRfdGVzdF9yZXNvdXJj
ZV9jb250ZXh0ICpjdHggPSBremFsbG9jX29iaigqY3R4KTsKKwlzdHJ1Y3Qga3VuaXRfYXR0
cmlidXRlcyAqY3R4X3Rlc3RfYXR0cjsKIAogCUtVTklUX0FTU0VSVF9OT1RfRVJSX09SX05V
TEwodGVzdCwgY3R4KTsKIAogCXRlc3QtPnByaXYgPSBjdHg7CiAKLQlrdW5pdF9pbml0X3Rl
c3QoJmN0eC0+dGVzdCwgInRlc3RfdGVzdF9jb250ZXh0IiwgTlVMTCk7CisJY3R4X3Rlc3Rf
YXR0ciA9IGt6YWxsb2Nfb2JqKCpjdHhfdGVzdF9hdHRyLCBHRlBfS0VSTkVMKTsKKwlLVU5J
VF9BU1NFUlRfTk9UX0VSUl9PUl9OVUxMKHRlc3QsIGN0eF90ZXN0X2F0dHIpOworCisJY3R4
X3Rlc3RfYXR0ci0+c3BlZWQgPSBLVU5JVF9TUEVFRF9OT1JNQUw7CisJY3R4X3Rlc3RfYXR0
ci0+cnVzdF9zaG91bGRfcGFuaWMgPSBmYWxzZTsKKworCWt1bml0X2luaXRfdGVzdCgmY3R4
LT50ZXN0LCAidGVzdF90ZXN0X2NvbnRleHQiLCBOVUxMLCBjdHhfdGVzdF9hdHRyKTsKIAog
CXJldHVybiAwOwogfQpAQCAtNTUzLDYgKzU2MCw3IEBAIHN0YXRpYyB2b2lkIGt1bml0X3Jl
c291cmNlX3Rlc3RfZXhpdChzdHJ1Y3Qga3VuaXQgKnRlc3QpCiB7CiAJc3RydWN0IGt1bml0
X3Rlc3RfcmVzb3VyY2VfY29udGV4dCAqY3R4ID0gdGVzdC0+cHJpdjsKIAorCWtmcmVlKGN0
eC0+dGVzdC5hdHRyKTsKIAlrdW5pdF9jbGVhbnVwKCZjdHgtPnRlc3QpOwogCWtmcmVlKGN0
eCk7CiB9CkBAIC02NjYsOCArNjc0LDEyIEBAIHN0YXRpYyBzdHJ1Y3Qga3VuaXRfc3VpdGUg
a3VuaXRfbG9nX3Rlc3Rfc3VpdGUgPSB7CiBzdGF0aWMgdm9pZCBrdW5pdF9zdGF0dXNfc2V0
X2ZhaWx1cmVfdGVzdChzdHJ1Y3Qga3VuaXQgKnRlc3QpCiB7CiAJc3RydWN0IGt1bml0IGZh
a2U7CisJc3RydWN0IGt1bml0X2F0dHJpYnV0ZXMgYXR0ciA9IHsKKwkJLnNwZWVkID0gS1VO
SVRfU1BFRURfTk9STUFMLAorCQkucnVzdF9zaG91bGRfcGFuaWMgPSBmYWxzZSwKKwl9Owog
Ci0Ja3VuaXRfaW5pdF90ZXN0KCZmYWtlLCAiZmFrZSB0ZXN0IiwgTlVMTCk7CisJa3VuaXRf
aW5pdF90ZXN0KCZmYWtlLCAiZmFrZSB0ZXN0IiwgTlVMTCwgJmF0dHIpOwogCiAJS1VOSVRf
RVhQRUNUX0VRKHRlc3QsIGZha2Uuc3RhdHVzLCAoZW51bSBrdW5pdF9zdGF0dXMpS1VOSVRf
U1VDQ0VTUyk7CiAJa3VuaXRfc2V0X2ZhaWx1cmUoJmZha2UpOwpAQCAtNjc3LDggKzY4OSwx
MiBAQCBzdGF0aWMgdm9pZCBrdW5pdF9zdGF0dXNfc2V0X2ZhaWx1cmVfdGVzdChzdHJ1Y3Qg
a3VuaXQgKnRlc3QpCiBzdGF0aWMgdm9pZCBrdW5pdF9zdGF0dXNfbWFya19za2lwcGVkX3Rl
c3Qoc3RydWN0IGt1bml0ICp0ZXN0KQogewogCXN0cnVjdCBrdW5pdCBmYWtlOworCXN0cnVj
dCBrdW5pdF9hdHRyaWJ1dGVzIGF0dHIgPSB7CisJCS5zcGVlZCA9IEtVTklUX1NQRUVEX05P
Uk1BTCwKKwkJLnJ1c3Rfc2hvdWxkX3BhbmljID0gZmFsc2UsCisJfTsKIAotCWt1bml0X2lu
aXRfdGVzdCgmZmFrZSwgImZha2UgdGVzdCIsIE5VTEwpOworCWt1bml0X2luaXRfdGVzdCgm
ZmFrZSwgImZha2UgdGVzdCIsIE5VTEwsICZhdHRyKTsKIAogCS8qIEJlZm9yZTogU2hvdWxk
IGJlIFNVQ0NFU1Mgd2l0aCBubyBjb21tZW50LiAqLwogCUtVTklUX0VYUEVDVF9FUSh0ZXN0
LCBmYWtlLnN0YXR1cywgS1VOSVRfU1VDQ0VTUyk7CkBAIC03MTUsOCArNzMxLDEyIEBAIHN0
YXRpYyB2b2lkIGt1bml0X2N1cnJlbnRfdGVzdChzdHJ1Y3Qga3VuaXQgKnRlc3QpCiBzdGF0
aWMgdm9pZCBrdW5pdF9jdXJyZW50X2ZhaWxfdGVzdChzdHJ1Y3Qga3VuaXQgKnRlc3QpCiB7
CiAJc3RydWN0IGt1bml0IGZha2U7CisJc3RydWN0IGt1bml0X2F0dHJpYnV0ZXMgYXR0ciA9
IHsKKwkJLnNwZWVkID0gS1VOSVRfU1BFRURfTk9STUFMLAorCQkucnVzdF9zaG91bGRfcGFu
aWMgPSBmYWxzZSwKKwl9OwogCi0Ja3VuaXRfaW5pdF90ZXN0KCZmYWtlLCAiZmFrZSB0ZXN0
IiwgTlVMTCk7CisJa3VuaXRfaW5pdF90ZXN0KCZmYWtlLCAiZmFrZSB0ZXN0IiwgTlVMTCwg
JmF0dHIpOwogCUtVTklUX0VYUEVDVF9FUSh0ZXN0LCBmYWtlLnN0YXR1cywgS1VOSVRfU1VD
Q0VTUyk7CiAKIAkvKiBTZXQgY3VycmVudC0+a3VuaXRfdGVzdCB0byBmYWtlIHRlc3QuICov
CkBAIC04ODEsOCArOTAxLDEyIEBAIHN0YXRpYyB2b2lkIGt1bml0X3N0dWJfdGVzdChzdHJ1
Y3Qga3VuaXQgKnRlc3QpCiAJCXZvaWQgKnJlYWxfZm5fYWRkcjsKIAkJdm9pZCAqcmVwbGFj
ZW1lbnRfYWRkcjsKIAl9ICpzdHViX2N0eDsKKwlzdHJ1Y3Qga3VuaXRfYXR0cmlidXRlcyBh
dHRyID0geworCQkuc3BlZWQgPSBLVU5JVF9TUEVFRF9OT1JNQUwsCisJCS5ydXN0X3Nob3Vs
ZF9wYW5pYyA9IGZhbHNlLAorCX07CiAKLQlrdW5pdF9pbml0X3Rlc3QoJmZha2VfdGVzdCwg
Imt1bml0X3N0dWJfZmFrZV90ZXN0IiwgTlVMTCk7CisJa3VuaXRfaW5pdF90ZXN0KCZmYWtl
X3Rlc3QsICJrdW5pdF9zdHViX2Zha2VfdGVzdCIsIE5VTEwsICZhdHRyKTsKIAlLVU5JVF9B
U1NFUlRfRVEodGVzdCwgZmFrZV90ZXN0LnN0YXR1cywgS1VOSVRfU1VDQ0VTUyk7CiAJS1VO
SVRfQVNTRVJUX0VRKHRlc3QsIGxpc3RfY291bnRfbm9kZXMoJmZha2VfdGVzdC5yZXNvdXJj
ZXMpLCAwKTsKIApkaWZmIC0tZ2l0IGEvbGliL2t1bml0L3BsYXRmb3JtLXRlc3QuYyBiL2xp
Yi9rdW5pdC9wbGF0Zm9ybS10ZXN0LmMKaW5kZXggZTNkZWJiOGZiY2VmLi40ZTYwMDc5YThh
MGIgMTAwNjQ0Ci0tLSBhL2xpYi9rdW5pdC9wbGF0Zm9ybS10ZXN0LmMKKysrIGIvbGliL2t1
bml0L3BsYXRmb3JtLXRlc3QuYwpAQCAtNzEsOCArNzEsMTIgQEAgc3RhdGljIHZvaWQga3Vu
aXRfcGxhdGZvcm1fZGV2aWNlX2FkZF9jbGVhbnNfdXAoc3RydWN0IGt1bml0ICp0ZXN0KQog
CWNvbnN0IGludCBpZCA9IC0xOwogCXN0cnVjdCBrdW5pdCBmYWtlOwogCXN0cnVjdCBkZXZp
Y2UgKmRldjsKKwlzdHJ1Y3Qga3VuaXRfYXR0cmlidXRlcyBhdHRyID0geworCQkuc3BlZWQg
PSBLVU5JVF9TUEVFRF9OT1JNQUwsCisJCS5ydXN0X3Nob3VsZF9wYW5pYyA9IGZhbHNlLAor
CX07CiAKLQlrdW5pdF9pbml0X3Rlc3QoJmZha2UsICJrdW5pdF9wbGF0Zm9ybV9kZXZpY2Vf
YWRkX2Zha2VfdGVzdCIsIE5VTEwpOworCWt1bml0X2luaXRfdGVzdCgmZmFrZSwgImt1bml0
X3BsYXRmb3JtX2RldmljZV9hZGRfZmFrZV90ZXN0IiwgTlVMTCwgJmF0dHIpOwogCUtVTklU
X0FTU0VSVF9FUSh0ZXN0LCBmYWtlLnN0YXR1cywgS1VOSVRfU1VDQ0VTUyk7CiAKIAlwZGV2
ID0ga3VuaXRfcGxhdGZvcm1fZGV2aWNlX2FsbG9jKCZmYWtlLCBuYW1lLCBpZCk7CmRpZmYg
LS1naXQgYS9saWIva3VuaXQvc3RyaW5nLXN0cmVhbS10ZXN0LmMgYi9saWIva3VuaXQvc3Ry
aW5nLXN0cmVhbS10ZXN0LmMKaW5kZXggNzczNGUzMzE1NmY5Li4zZjQzZmIzZGMxNDQgMTAw
NjQ0Ci0tLSBhL2xpYi9rdW5pdC9zdHJpbmctc3RyZWFtLXRlc3QuYworKysgYi9saWIva3Vu
aXQvc3RyaW5nLXN0cmVhbS10ZXN0LmMKQEAgLTEyMiwxMSArMTIyLDE4IEBAIHN0YXRpYyB2
b2lkIHN0cmluZ19zdHJlYW1fcmVzb3VyY2VfZnJlZV90ZXN0KHN0cnVjdCBrdW5pdCAqdGVz
dCkKIHsKIAlzdHJ1Y3Qgc3RyaW5nX3N0cmVhbV90ZXN0X3ByaXYgKnByaXYgPSB0ZXN0LT5w
cml2OwogCXN0cnVjdCBrdW5pdCAqZmFrZV90ZXN0OworCXN0cnVjdCBrdW5pdF9hdHRyaWJ1
dGVzICpmYWtlX2F0dHI7CiAKIAlmYWtlX3Rlc3QgPSBrdW5pdF9remFsbG9jKHRlc3QsIHNp
emVvZigqZmFrZV90ZXN0KSwgR0ZQX0tFUk5FTCk7CiAJS1VOSVRfQVNTRVJUX05PVF9FUlJf
T1JfTlVMTCh0ZXN0LCBmYWtlX3Rlc3QpOwogCi0Ja3VuaXRfaW5pdF90ZXN0KGZha2VfdGVz
dCwgInN0cmluZ19zdHJlYW1fZmFrZV90ZXN0IiwgTlVMTCk7CisJZmFrZV9hdHRyID0ga3Vu
aXRfa3phbGxvYyh0ZXN0LCBzaXplb2YoKmZha2VfYXR0ciksIEdGUF9LRVJORUwpOworCUtV
TklUX0FTU0VSVF9OT1RfRVJSX09SX05VTEwodGVzdCwgZmFrZV9hdHRyKTsKKworCWZha2Vf
YXR0ci0+c3BlZWQgPSBLVU5JVF9TUEVFRF9OT1JNQUw7CisJZmFrZV9hdHRyLT5ydXN0X3No
b3VsZF9wYW5pYyA9IGZhbHNlOworCisJa3VuaXRfaW5pdF90ZXN0KGZha2VfdGVzdCwgInN0
cmluZ19zdHJlYW1fZmFrZV90ZXN0IiwgTlVMTCwgZmFrZV9hdHRyKTsKIAlmYWtlX3Rlc3Qt
PnByaXYgPSBwcml2OwogCiAJLyoKZGlmZiAtLWdpdCBhL2xpYi9rdW5pdC90ZXN0LmMgYi9s
aWIva3VuaXQvdGVzdC5jCmluZGV4IDA5ZTNkYWJmYWMwYy4uMGVmODY5Mzg1YzQzIDEwMDY0
NAotLS0gYS9saWIva3VuaXQvdGVzdC5jCisrKyBiL2xpYi9rdW5pdC90ZXN0LmMKQEAgLTM1
MSw3ICszNTEsMTAgQEAgc3RhdGljIHZvaWQga3VuaXRfaW5pdF9wYXJhbXMoc3RydWN0IGt1
bml0ICp0ZXN0KQogCXRlc3QtPnBhcmFtc19hcnJheS5lbGVtX3NpemUgPSAwOwogfQogCi12
b2lkIGt1bml0X2luaXRfdGVzdChzdHJ1Y3Qga3VuaXQgKnRlc3QsIGNvbnN0IGNoYXIgKm5h
bWUsIHN0cnVjdCBzdHJpbmdfc3RyZWFtICpsb2cpCit2b2lkIGt1bml0X2luaXRfdGVzdChz
dHJ1Y3Qga3VuaXQgKnRlc3QsCisJCSAgICAgY29uc3QgY2hhciAqbmFtZSwKKwkJICAgICBz
dHJ1Y3Qgc3RyaW5nX3N0cmVhbSAqbG9nLAorCQkgICAgIHN0cnVjdCBrdW5pdF9hdHRyaWJ1
dGVzICphdHRyaWJ1dGVzKQogewogCXNwaW5fbG9ja19pbml0KCZ0ZXN0LT5sb2NrKTsKIAlJ
TklUX0xJU1RfSEVBRCgmdGVzdC0+cmVzb3VyY2VzKTsKQEAgLTM1OSw2ICszNjIsNyBAQCB2
b2lkIGt1bml0X2luaXRfdGVzdChzdHJ1Y3Qga3VuaXQgKnRlc3QsIGNvbnN0IGNoYXIgKm5h
bWUsIHN0cnVjdCBzdHJpbmdfc3RyZWFtCiAJdGVzdC0+bG9nID0gbG9nOwogCWlmICh0ZXN0
LT5sb2cpCiAJCXN0cmluZ19zdHJlYW1fY2xlYXIobG9nKTsKKwl0ZXN0LT5hdHRyID0gYXR0
cmlidXRlczsKIAl0ZXN0LT5zdGF0dXMgPSBLVU5JVF9TVUNDRVNTOwogCXRlc3QtPnN0YXR1
c19jb21tZW50WzBdID0gJ1wwJzsKIAlrdW5pdF9pbml0X3BhcmFtcyh0ZXN0KTsKQEAgLTcy
NCw3ICs3MjgsNyBAQCBrdW5pdF9ydW5fcGFyYW1fdGVzdChzdHJ1Y3Qga3VuaXRfc3VpdGUg
KnN1aXRlLCBzdHJ1Y3Qga3VuaXRfY2FzZSAqdGVzdF9jYXNlLAogCQkJLnBhcmFtX2luZGV4
ID0gKyt0ZXN0LT5wYXJhbV9pbmRleCwKIAkJCS5wYXJlbnQgPSB0ZXN0LAogCQl9OwotCQlr
dW5pdF9pbml0X3Rlc3QoJnBhcmFtX3Rlc3QsIHRlc3RfY2FzZS0+bmFtZSwgTlVMTCk7CisJ
CWt1bml0X2luaXRfdGVzdCgmcGFyYW1fdGVzdCwgdGVzdF9jYXNlLT5uYW1lLCBOVUxMLCAm
dGVzdF9jYXNlLT5hdHRyKTsKIAkJcGFyYW1fdGVzdC5sb2cgPSB0ZXN0X2Nhc2UtPmxvZzsK
IAkJa3VuaXRfcnVuX2Nhc2VfY2F0Y2hfZXJyb3JzKHN1aXRlLCB0ZXN0X2Nhc2UsICZwYXJh
bV90ZXN0KTsKIApAQCAtNzY0LDcgKzc2OCw3IEBAIGt1bml0X3J1bl9vbmVfdGVzdChzdHJ1
Y3Qga3VuaXRfc3VpdGUgKnN1aXRlLCBzdHJ1Y3Qga3VuaXRfY2FzZSAqdGVzdF9jYXNlLAog
CXN0cnVjdCBrdW5pdCB0ZXN0ID0geyAucGFyYW1fdmFsdWUgPSBOVUxMLCAucGFyYW1faW5k
ZXggPSAwIH07CiAJc3RydWN0IGt1bml0X3Jlc3VsdF9zdGF0cyBwYXJhbV9zdGF0cyA9IHsg
MCB9OwogCi0Ja3VuaXRfaW5pdF90ZXN0KCZ0ZXN0LCB0ZXN0X2Nhc2UtPm5hbWUsIHRlc3Rf
Y2FzZS0+bG9nKTsKKwlrdW5pdF9pbml0X3Rlc3QoJnRlc3QsIHRlc3RfY2FzZS0+bmFtZSwg
dGVzdF9jYXNlLT5sb2csICZ0ZXN0X2Nhc2UtPmF0dHIpOwogCWlmICh0ZXN0X2Nhc2UtPnN0
YXR1cyA9PSBLVU5JVF9TS0lQUEVEKSB7CiAJCS8qIFRlc3QgbWFya2VkIGFzIHNraXAgKi8K
IAkJdGVzdC5zdGF0dXMgPSBLVU5JVF9TS0lQUEVEOwpkaWZmIC0tZ2l0IGEvcnVzdC9rZXJu
ZWwvYml0bWFwLnJzIGIvcnVzdC9rZXJuZWwvYml0bWFwLnJzCmluZGV4IDYxMGQ1NjU1MzVj
Yy4uOTQyYzBjYmM5OTRiIDEwMDY0NAotLS0gYS9ydXN0L2tlcm5lbC9iaXRtYXAucnMKKysr
IGIvcnVzdC9rZXJuZWwvYml0bWFwLnJzCkBAIC03NzcsMTUgKzc3NywxNSBAQCBmbiBvd25l
ZF9iaXRtYXBfb3V0X29mX2JvdW5kcygpIC0+IFJlc3VsdDwoKSwgQWxsb2NFcnJvcj4gewog
ICAgICAgICBPaygoKSkKICAgICB9CiAKLSAgICAvLyBUT0RPOiB1bmNvbW1lbnQgb25jZSBr
dW5pdCBzdXBwb3J0cyBgI1tzaG91bGRfcGFuaWNdYC4KLSAgICAvLyAjW2NmZyhDT05GSUdf
UlVTVF9CSVRNQVBfSEFSREVORUQpXQotICAgIC8vICNbdGVzdF0KLSAgICAvLyAjW3Nob3Vs
ZF9wYW5pY10KLSAgICAvLyBmbiBvd25lZF9iaXRtYXBfb3V0X29mX2JvdW5kcygpIC0+IFJl
c3VsdDwoKSwgQWxsb2NFcnJvcj4gewotICAgIC8vICAgICBsZXQgbXV0IGIgPSBCaXRtYXBW
ZWM6Om5ldygxMjgsIEdGUF9LRVJORUwpPzsKLSAgICAvLwotICAgIC8vICAgICBiLnNldF9i
aXQoMjA0OCk7Ci0gICAgLy8gfQorICAgICNbdGVzdF0KKyAgICAjW2NmZyhDT05GSUdfUlVT
VF9CSVRNQVBfSEFSREVORUQpXQorICAgICNbc2hvdWxkX3BhbmljXQorICAgIGZuIG93bmVk
X2JpdG1hcF9vdXRfb2ZfYm91bmRzKCkgLT4gUmVzdWx0PCgpLCBBbGxvY0Vycm9yPiB7Cisg
ICAgICAgIGxldCBtdXQgYiA9IEJpdG1hcFZlYzo6bmV3KDEyOCwgR0ZQX0tFUk5FTCk/Owor
CisgICAgICAgIGIuc2V0X2JpdCgyMDQ4KTsKKyAgICAgICAgT2soKCkpCisgICAgfQogCiAg
ICAgI1t0ZXN0XQogICAgIGZuIGJpdG1hcF9jb3B5X2FuZF9leHRlbmQoKSAtPiBSZXN1bHQ8
KCksIEFsbG9jRXJyb3I+IHsKZGlmZiAtLWdpdCBhL3J1c3Qva2VybmVsL2t1bml0LnJzIGIv
cnVzdC9rZXJuZWwva3VuaXQucnMKaW5kZXggMjVmZjI3MmQyOWIyLi43NmJlNjE1NmY0NTIg
MTAwNjQ0Ci0tLSBhL3J1c3Qva2VybmVsL2t1bml0LnJzCisrKyBiL3J1c3Qva2VybmVsL2t1
bml0LnJzCkBAIC0yMDksNiArMjA5LDcgQEAgcHViIGNvbnN0IGZuIGt1bml0X2Nhc2UoCiAg
ICAgICAgIG5hbWU6IGtlcm5lbDo6c3RyOjphc19jaGFyX3B0cl9pbl9jb25zdF9jb250ZXh0
KG5hbWUpLAogICAgICAgICBhdHRyOiBrZXJuZWw6OmJpbmRpbmdzOjprdW5pdF9hdHRyaWJ1
dGVzIHsKICAgICAgICAgICAgIHNwZWVkOiBrZXJuZWw6OmJpbmRpbmdzOjprdW5pdF9zcGVl
ZF9LVU5JVF9TUEVFRF9OT1JNQUwsCisgICAgICAgICAgICBydXN0X3Nob3VsZF9wYW5pYzog
ZmFsc2UsCiAgICAgICAgIH0sCiAgICAgICAgIGdlbmVyYXRlX3BhcmFtczogTm9uZSwKICAg
ICAgICAgc3RhdHVzOiBrZXJuZWw6OmJpbmRpbmdzOjprdW5pdF9zdGF0dXNfS1VOSVRfU1VD
Q0VTUywKQEAgLTI4NCw2ICsyODUsNyBAQCBtYWNyb19ydWxlcyEga3VuaXRfdW5zYWZlX3Rl
c3Rfc3VpdGUgewogICAgICAgICAgICAgICAgICAgICBleGl0OiBOb25lLAogICAgICAgICAg
ICAgICAgICAgICBhdHRyOiA6Omtlcm5lbDo6YmluZGluZ3M6Omt1bml0X2F0dHJpYnV0ZXMg
ewogICAgICAgICAgICAgICAgICAgICAgICAgc3BlZWQ6IDo6a2VybmVsOjpiaW5kaW5nczo6
a3VuaXRfc3BlZWRfS1VOSVRfU1BFRURfTk9STUFMLAorICAgICAgICAgICAgICAgICAgICAg
ICAgcnVzdF9zaG91bGRfcGFuaWM6IGZhbHNlLAogICAgICAgICAgICAgICAgICAgICB9LAog
ICAgICAgICAgICAgICAgICAgICBzdGF0dXNfY29tbWVudDogWzA7IDI1NnVzaXplXSwKICAg
ICAgICAgICAgICAgICAgICAgZGVidWdmczogOjpjb3JlOjpwdHI6Om51bGxfbXV0KCksCkBA
IC0zMzUsOCArMzM3LDIwIEBAIHB1YiBmbiBpbl9rdW5pdF90ZXN0KCkgLT4gYm9vbCB7CiAj
W2NmZyhDT05GSUdfUlVTVF9LVU5JVF9TRUxGVEVTVCldCiAjW2t1bml0X3Rlc3RzKHJ1c3Rf
a2VybmVsX2t1bml0KV0KIG1vZCB0ZXN0cyB7CisgICAgIyFbZXhwZWN0KGNsaXBweTo6YXNz
ZXJ0aW9uc19vbl9jb25zdGFudHMsIHJlYXNvbiA9ICJUZXN0aW5nIGZhaWx1cmUgYmVoYXZp
b3IiKV0KKwogICAgIHVzZSBzdXBlcjo6KjsKIAorICAgIHN0cnVjdCBUZXN0U3RydWN0Owor
CisgICAgaW1wbCBUZXN0U3RydWN0IHsKKyAgICAgICAgLy8gVGhpcyBhc3NlcnQgZG9lcyBu
b3QgZ2V0IHJlcGxhY2VkIHdpdGgga3VuaXRfYXNzZXJ0LCBzaW5jZSB0aGlzIGlzIG5vdCBh
ICNbdGVzdF0KKyAgICAgICAgLy8gZnVuY3Rpb24uCisgICAgICAgIHB1YihjcmF0ZSkgZm4g
ZXNjYXBlZF9hc3NlcnQoKSB7CisgICAgICAgICAgICBhc3NlcnQhKGZhbHNlKTsKKyAgICAg
ICAgfQorICAgIH0KKwogICAgICNbdGVzdF0KICAgICBmbiBydXN0X3Rlc3Rfa3VuaXRfZXhh
bXBsZV90ZXN0KCkgewogICAgICAgICBhc3NlcnRfZXEhKDEgKyAxLCAyKTsKQEAgLTM0Nyw2
ICszNjEsNDYgQEAgZm4gcnVzdF90ZXN0X2t1bml0X2luX2t1bml0X3Rlc3QoKSB7CiAgICAg
ICAgIGFzc2VydCEoaW5fa3VuaXRfdGVzdCgpKTsKICAgICB9CiAKKyAgICAvLyBUZXN0cyB3
aXRoIGNmZyBoYXZlIHRoZSBzYW1lIG5hbWUgb24gcHVycG9zZSBiZWNhdXNlIHdlIGFyZSBp
bXBsaWNpdGx5IHRlc3RpbmcgdGhhdAorICAgIC8vIHRlc3RzIHdpdGggdGhlIHNhbWUgbmFt
ZSBidXQgZGlmZmVyZW50IGNvbmZpZ3MgZG8gbm90IHRocm93IGEgY29tcGlsYXRpb24gZXJy
b3IKKyAgICAjW3Rlc3RdCisgICAgI1tjZmcoQ09ORklHX1JVU1RfS1VOSVRfU0VMRlRFU1Qg
PSAieSIpXQorICAgIGZuIHJ1c3RfdGVzdF9rdW5pdF9ydW5fb25seV9hY3RpdmVfY2ZnKCkg
eworICAgICAgICBhc3NlcnQhKGluX2t1bml0X3Rlc3QoKSk7CisgICAgfQorCisgICAgI1t0
ZXN0XQorICAgICNbY2ZnKENPTkZJR19SVVNUX0tVTklUX1NFTEZURVNUID0gIm4iKV0KKyAg
ICBmbiBydXN0X3Rlc3Rfa3VuaXRfcnVuX29ubHlfYWN0aXZlX2NmZygpIHsKKyAgICAgICAg
Ly8gVGhpcyB0ZXN0IHNob3VsZCBuZXZlciBydW4gYmVjYXVzZSBvZiB0aGUgYGNmZ2AuCisg
ICAgICAgIGFzc2VydCEoZmFsc2UpCisgICAgfQorCisgICAgI1t0ZXN0XQorICAgICNbY2Zn
KENPTkZJR19SVVNUX0tVTklUX1NFTEZURVNUID0gIklOVkFMSURfVkFMVUUiKV0KKyAgICBm
biBydXN0X3Rlc3Rfa3VuaXRfcnVuX29ubHlfYWN0aXZlX2NmZygpIHsKKyAgICAgICAgLy8g
VGhpcyB0ZXN0IHNob3VsZCBuZXZlciBydW4gYmVjYXVzZSBvZiB0aGUgYGNmZ2AuCisgICAg
ICAgIGFzc2VydCEoZmFsc2UpCisgICAgfQorCisgICAgI1t0ZXN0XQorICAgICNbc2hvdWxk
X3BhbmljXQorICAgIGZuIHJ1c3RfdGVzdF9rdW5pdF9wYW5pY19pbl9rdW5pdF90ZXN0KCkg
eworICAgICAgICBwYW5pYyEoIlRoaXMgdGVzdCBzaG91bGQgcGFuaWMgYW5kIHBhc3MiKTsK
KyAgICB9CisKKyAgICAjW3Rlc3RdCisgICAgI1tzaG91bGRfcGFuaWNdCisgICAgZm4gcnVz
dF90ZXN0X2Fzc2VydF9mYWxzZV9zdWNjZXNzX3dpdGhfc2hvdWxkX3BhbmljKCkgeworICAg
ICAgICBhc3NlcnQhKGZhbHNlKQorICAgIH0KKworICAgICNbdGVzdF0KKyAgICAjW3Nob3Vs
ZF9wYW5pY10KKyAgICBmbiBydXN0X3Rlc3Rfc2hvdWxkX3BhbmljX3dpdGhfZXNjYXBlZF9h
c3NlcnQoKSB7CisgICAgICAgIFRlc3RTdHJ1Y3Q6OmVzY2FwZWRfYXNzZXJ0KCk7CisgICAg
fQorCiAgICAgI1t0ZXN0XQogICAgICNbY2ZnKG5vdChhbGwoKSkpXQogICAgIGZuIHJ1c3Rf
dGVzdF9rdW5pdF9hbHdheXNfZGlzYWJsZWRfdGVzdCgpIHsKZGlmZiAtLWdpdCBhL3J1c3Qv
a2VybmVsL2xpYi5ycyBiL3J1c3Qva2VybmVsL2xpYi5ycwppbmRleCAxYWI0MTEyOWQ1NTcu
LmJhOWUxYTA3YWFiOCAxMDA2NDQKLS0tIGEvcnVzdC9rZXJuZWwvbGliLnJzCisrKyBiL3J1
c3Qva2VybmVsL2xpYi5ycwpAQCAtMTc5LDEzICsxNzksNTIgQEAgaW1wbCBNb2R1bGVNZXRh
ZGF0YSBmb3IgTG9jYWxNb2R1bGUgewogfQogCiAjW2NmZyhub3QodGVzdGxpYikpXQotI1tw
YW5pY19oYW5kbGVyXQotZm4gcGFuaWMoaW5mbzogJmNvcmU6OnBhbmljOjpQYW5pY0luZm88
J18+KSAtPiAhIHsKKyNbaW5saW5lXQorZm4gYnVnX29uX3BhbmljKGluZm86ICZjb3JlOjpw
YW5pYzo6UGFuaWNJbmZvPCdfPikgLT4gISB7CiAgICAgcHJfZW1lcmchKCJ7fVxuIiwgaW5m
byk7CiAgICAgLy8gU0FGRVRZOiBGRkkgY2FsbC4KICAgICB1bnNhZmUgeyBiaW5kaW5nczo6
QlVHKCkgfTsKIH0KIAorI1tjZmcoYWxsKG5vdCh0ZXN0bGliKSwgbm90KENPTkZJR19LVU5J
VCA9ICJ5IikpKV0KKyNbcGFuaWNfaGFuZGxlcl0KK2ZuIHBhbmljKGluZm86ICZjb3JlOjpw
YW5pYzo6UGFuaWNJbmZvPCdfPikgLT4gISB7CisgICAgYnVnX29uX3BhbmljKGluZm8pOwor
fQorCisjW2NmZyhhbGwobm90KHRlc3RsaWIpLCBDT05GSUdfS1VOSVQgPSAieSIpKV0KKyNb
cGFuaWNfaGFuZGxlcl0KK2ZuIHBhbmljKGluZm86ICZjb3JlOjpwYW5pYzo6UGFuaWNJbmZv
PCdfPikgLT4gISB7CisgICAgLy8gU0FGRVRZOiBUaGlzIGZ1bmN0aW9uIGlzIHNhZmUgdG8g
Y2FsbCBldmVuIGlmIENPTkZJR19LVU5JVD1uLiBJZiBhIG51bGwgcG9pbnRlciBpcyByZXR1
cm5lZCwKKyAgICAvLyB0aGUgcGFuaWMgaXMgaGFuZGxlZCBzYW1lIGFzIGlmIENPTkZJR19L
VU5JVD1uLgorICAgIGxldCBrdW5pdF90ZXN0ID0gdW5zYWZlIHsgOjpiaW5kaW5nczo6a3Vu
aXRfZ2V0X2N1cnJlbnRfdGVzdCgpIH07CisgICAgaWYga3VuaXRfdGVzdC5pc19udWxsKCkg
eworICAgICAgICBidWdfb25fcGFuaWMoaW5mbyk7CisgICAgfSBlbHNlIHsKKyAgICAgICAg
Ly8gU0FGRVRZOiBXZSBhcmUgaW4gdGhlIGVsc2UgYnJhbmNoIG9mIGt1bml0X3Rlc3QuaXNf
bnVsbCgpIGNvbmRpdGlvbiwgbWVhbmluZyB0aGF0CisgICAgICAgIC8vIGA6OmJpbmRpbmdz
OjprdW5pdF9nZXRfY3VycmVudF90ZXN0KClgIHJldHVybmVkIGEga3VuaXQgc3RydWN0IHN1
Y2Nlc3NmdWxseS4KKyAgICAgICAgbGV0IHRlc3RfYXR0cmlidXRlcyA9IHVuc2FmZSB7ICgq
a3VuaXRfdGVzdCkuYXR0ciB9OworICAgICAgICBpZiB0ZXN0X2F0dHJpYnV0ZXMuaXNfbnVs
bCgpIHsKKyAgICAgICAgICAgIHVzZSBjcmF0ZTo6c3RyOjpDU3RyRXh0IGFzIF87CisgICAg
ICAgICAgICAvLyBTQUZFVFk6IFRlc3QgbmFtZSBzaG91bGQgYmUgc2V0IGJ5IEtVbml0IGZy
YW1ld29yayBhdCB0aGlzIHN0YWdlLgorICAgICAgICAgICAgbGV0IHRlc3Rfc3RyID0gdW5z
YWZlIHsgc3RyOjpDU3RyOjpmcm9tX2NoYXJfcHRyKCgqa3VuaXRfdGVzdCkubmFtZS5jYXN0
KCkpIH07CisgICAgICAgICAgICBwcl9lbWVyZyEoIlRlc3QgY2FzZSB7fSBoYXMgbm8gYXR0
cmlidXRlc1xuIiwgdGVzdF9zdHIpOworICAgICAgICAgICAgYnVnX29uX3BhbmljKGluZm8p
OworICAgICAgICB9CisgICAgICAgIC8vIFNBRkVUWTogV2UgYWxyZWFkeSB0ZXN0ZWQgdGhh
dCB0ZXN0X2F0dHJpYnV0ZXMuaXNfbnVsbCgpIGlzIGZhbHNlLCBtZWFuaW5nIHRoYXQgaXQg
aXMKKyAgICAgICAgLy8gc2FmZSB0byByZXRyaWV2ZSBpdHMgYXR0cmlidXRlcy4KKyAgICAg
ICAgZWxzZSBpZiB1bnNhZmUgeyAoKnRlc3RfYXR0cmlidXRlcykucnVzdF9zaG91bGRfcGFu
aWMgfSB7CisgICAgICAgICAgICAvLyBTQUZFVFk6IFdlIGFyZSBpbiB0aGUgZWxzZSBicmFu
Y2ggb2Yga3VuaXRfdGVzdC5pc19udWxsKCkgY29uZGl0aW9uLCBtZWFuaW5nIHRoYXQKKyAg
ICAgICAgICAgIC8vIGA6OmJpbmRpbmdzOjprdW5pdF9nZXRfY3VycmVudF90ZXN0KClgIHJl
dHVybmVkIGEga3VuaXQgc3RydWN0IHN1Y2Nlc3NmdWxseS4KKyAgICAgICAgICAgIHVuc2Fm
ZSB7CisgICAgICAgICAgICAgICAgYmluZGluZ3M6Ol9fa3VuaXRfYWJvcnQoa3VuaXRfdGVz
dCk7CisgICAgICAgICAgICB9OworICAgICAgICB9IGVsc2UgeworICAgICAgICAgICAgYnVn
X29uX3BhbmljKGluZm8pOworICAgICAgICB9CisgICAgfQorfQorCiAvLy8gUHJvZHVjZXMg
YSBwb2ludGVyIHRvIGFuIG9iamVjdCBmcm9tIGEgcG9pbnRlciB0byBvbmUgb2YgaXRzIGZp
ZWxkcy4KIC8vLwogLy8vIElmIHlvdSBlbmNvdW50ZXIgYSB0eXBlIG1pc21hdGNoIGR1ZSB0
byB0aGUgW2BPcGFxdWVgXSB0eXBlLCB0aGVuIHVzZSBbYE9wYXF1ZTo6Y2FzdF9pbnRvYF0g
b3IKZGlmZiAtLWdpdCBhL3J1c3QvbWFjcm9zL2t1bml0LnJzIGIvcnVzdC9tYWNyb3Mva3Vu
aXQucnMKaW5kZXggZTkxNTJiOWQ1MWY5Li40NzYzMTVjM2Y5ZTEgMTAwNjQ0Ci0tLSBhL3J1
c3QvbWFjcm9zL2t1bml0LnJzCisrKyBiL3J1c3QvbWFjcm9zL2t1bml0LnJzCkBAIC00NSw2
ICs0NSw4IEBAIHB1YihjcmF0ZSkgZm4ga3VuaXRfdGVzdHModGVzdF9zdWl0ZTogSWRlbnQs
IG11dCBtb2R1bGU6IEl0ZW1Nb2QpIC0+IFJlc3VsdDxUb2tlCiAKICAgICBsZXQgbXV0IHBy
b2Nlc3NlZF9pdGVtcyA9IFZlYzo6bmV3KCk7CiAgICAgbGV0IG11dCB0ZXN0X2Nhc2VzID0g
VmVjOjpuZXcoKTsKKyAgICBsZXQgbXV0IHRlc3RfY2FzZXNfY2ZncyA9IFZlYzo6bmV3KCk7
CisgICAgbGV0IG11dCB0ZXN0X2Nhc2VfbnVtYmVyOiB1MzIgPSAxOwogCiAgICAgLy8gR2Vu
ZXJhdGUgdGhlIHRlc3QgS1VuaXQgdGVzdCBzdWl0ZSBhbmQgYSB0ZXN0IGNhc2UgZm9yIGVh
Y2ggYCNbdGVzdF1gLgogICAgIC8vCkBAIC0xMDYsNjIgKzEwOCw5NSBAQCBwdWIoY3JhdGUp
IGZuIGt1bml0X3Rlc3RzKHRlc3Rfc3VpdGU6IElkZW50LCBtdXQgbW9kdWxlOiBJdGVtTW9k
KSAtPiBSZXN1bHQ8VG9rZQogICAgICAgICAgICAgLmNsb25lZCgpCiAgICAgICAgICAgICAu
Y29sbGVjdCgpOwogCi0gICAgICAgIC8vIEJlZm9yZSB0aGUgdGVzdCwgb3ZlcnJpZGUgdXN1
YWwgYGFzc2VydCFgIGFuZCBgYXNzZXJ0X2VxIWAgbWFjcm9zIHdpdGggb25lcyB0aGF0IGNh
bGwKLSAgICAgICAgLy8gS1VuaXQgaW5zdGVhZC4KKyAgICAgICAgbGV0IHNob3VsZF9wYW5p
YyA9IGYKKyAgICAgICAgICAgIC5hdHRycworICAgICAgICAgICAgLmV4dHJhY3RfaWYoLi4s
IHxhdHRyfCBhdHRyLnBhdGgoKS5pc19pZGVudCgic2hvdWxkX3BhbmljIikpCisgICAgICAg
ICAgICAuY291bnQoKQorICAgICAgICAgICAgPiAwOworCisgICAgICAgIC8vIEluc2lkZSB0
aGUgdGVzdCwgb3ZlcnJpZGUgdXN1YWwgYGFzc2VydCFgIGFuZCBgYXNzZXJ0X2VxIWAgbWFj
cm9zIHdpdGggb25lcyB0aGF0IGNhbGwKKyAgICAgICAgLy8gS1VuaXQgaW5zdGVhZCB1bmxl
c3MgdGhlIHRlc3Qgc2hvdWxkIHBhbmljLiBGb3IgdGVzdHMgZXhwZWN0ZWQgdG8gcGFuaWMs
IGFzc2VydGlvbnMgYXJlCisgICAgICAgIC8vIG5vdCBvdmVyd3JpdHRlbiBzbyB0aGV5IGNh
biBiZSBoYW5kbGVkIGJ5IHRoZSBSdXN0J3MgcGFuaWMgaGFuZGxlci4KICAgICAgICAgbGV0
IHRlc3Rfc3RyID0gdGVzdC50b19zdHJpbmcoKTsKLSAgICAgICAgcHJvY2Vzc2VkX2l0ZW1z
LnB1c2gocGFyc2VfcXVvdGUhIHsKLSAgICAgICAgICAgICNbYWxsb3codW51c2VkKV0KLSAg
ICAgICAgICAgIG1hY3JvX3J1bGVzISBhc3NlcnQgewotICAgICAgICAgICAgICAgICgkY29u
ZDpleHByICQoLCk/KSA9PiB7ewotICAgICAgICAgICAgICAgICAgICBrZXJuZWw6Omt1bml0
X2Fzc2VydCEoI3Rlc3Rfc3RyLCAkY29uZCk7Ci0gICAgICAgICAgICAgICAgfX0KLSAgICAg
ICAgICAgIH0KLSAgICAgICAgfSk7Ci0gICAgICAgIHByb2Nlc3NlZF9pdGVtcy5wdXNoKHBh
cnNlX3F1b3RlISB7Ci0gICAgICAgICAgICAjW2FsbG93KHVudXNlZCldCi0gICAgICAgICAg
ICBtYWNyb19ydWxlcyEgYXNzZXJ0X2VxIHsKLSAgICAgICAgICAgICAgICAoJGxlZnQ6ZXhw
ciwgJHJpZ2h0OmV4cHIgJCgsKT8pID0+IHt7Ci0gICAgICAgICAgICAgICAgICAgIGtlcm5l
bDo6a3VuaXRfYXNzZXJ0X2VxISgjdGVzdF9zdHIsICRsZWZ0LCAkcmlnaHQpOwotICAgICAg
ICAgICAgICAgIH19Ci0gICAgICAgICAgICB9Ci0gICAgICAgIH0pOworICAgICAgICBpZiAh
c2hvdWxkX3BhbmljIHsKKyAgICAgICAgICAgIGYuYmxvY2suc3RtdHMuaW5zZXJ0KAorICAg
ICAgICAgICAgICAgIDAsCisgICAgICAgICAgICAgICAgcGFyc2VfcXVvdGUhIHsKKyAgICAg
ICAgICAgICAgICAgICAgI1thbGxvdyh1bnVzZWQpXQorICAgICAgICAgICAgICAgICAgICBt
YWNyb19ydWxlcyEgYXNzZXJ0IHsKKyAgICAgICAgICAgICAgICAgICAgICAgICgkY29uZDpl
eHByICQoLCk/KSA9PiB7eworICAgICAgICAgICAgICAgICAgICAgICAgICAgIGtlcm5lbDo6
a3VuaXRfYXNzZXJ0ISgjdGVzdF9zdHIsICRjb25kKTsKKyAgICAgICAgICAgICAgICAgICAg
ICAgIH19CisgICAgICAgICAgICAgICAgICAgIH0KKyAgICAgICAgICAgICAgICB9LAorICAg
ICAgICAgICAgKTsKKyAgICAgICAgICAgIGYuYmxvY2suc3RtdHMuaW5zZXJ0KAorICAgICAg
ICAgICAgICAgIDAsCisgICAgICAgICAgICAgICAgcGFyc2VfcXVvdGUhIHsKKyAgICAgICAg
ICAgICAgICAgICAgI1thbGxvdyh1bnVzZWQpXQorICAgICAgICAgICAgICAgICAgICBtYWNy
b19ydWxlcyEgYXNzZXJ0X2VxIHsKKyAgICAgICAgICAgICAgICAgICAgICAgICgkbGVmdDpl
eHByLCAkcmlnaHQ6ZXhwciAkKCwpPykgPT4ge3sKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBrZXJuZWw6Omt1bml0X2Fzc2VydF9lcSEoI3Rlc3Rfc3RyLCAkbGVmdCwgJHJpZ2h0
KTsKKyAgICAgICAgICAgICAgICAgICAgICAgIH19CisgICAgICAgICAgICAgICAgICAgIH0K
KyAgICAgICAgICAgICAgICB9LAorICAgICAgICAgICAgKTsKKyAgICAgICAgfQogCiAgICAg
ICAgIC8vIEFkZCBiYWNrIHRoZSB0ZXN0IGl0ZW0uCiAgICAgICAgIHByb2Nlc3NlZF9pdGVt
cy5wdXNoKEl0ZW06OkZuKGYpKTsKIAotICAgICAgICBsZXQga3VuaXRfd3JhcHBlcl9mbl9u
YW1lID0gZm9ybWF0X2lkZW50ISgia3VuaXRfcnVzdF93cmFwcGVyX3t0ZXN0fSIpOworICAg
ICAgICBsZXQga3VuaXRfd3JhcHBlcl9mbl9uYW1lID0gZm9ybWF0X2lkZW50ISgia3VuaXRf
cnVzdF93cmFwcGVyX3t0ZXN0fV97dGVzdF9jYXNlX251bWJlcn0iKTsKICAgICAgICAgbGV0
IHRlc3RfY3N0ciA9IExpdENTdHI6Om5ldygKICAgICAgICAgICAgICZDU3RyaW5nOjpuZXco
dGVzdF9zdHIuYXNfc3RyKCkpLmV4cGVjdCgiaWRlbnRpZmllciBjYW5ub3QgY29udGFpbiBO
VUwiKSwKICAgICAgICAgICAgIHRlc3Quc3BhbigpLAogICAgICAgICApOworICAgICAgICBs
ZXQgYXNzZXJ0aW9uID0gaWYgc2hvdWxkX3BhbmljIHsKKyAgICAgICAgICAgIHF1b3RlISgK
KyAgICAgICAgICAgICAgICBsZXQgXyA9ICN0ZXN0KCk7CisgICAgICAgICAgICAgICAgOjpr
ZXJuZWw6Omt1bml0OjplcnIoOjprZXJuZWw6OnByZWx1ZGU6OmZtdCEoCisgICAgICAgICAg
ICAgICAgICAgICIgICAgRXhwZWN0ZWQge30gdG8gcGFuaWNcbiIsICN0ZXN0X3N0cgorICAg
ICAgICAgICAgICAgICkpOworICAgICAgICAgICAgICAgICgqX3Rlc3QpLnN0YXR1cyA9IDo6
a2VybmVsOjpiaW5kaW5nczo6a3VuaXRfc3RhdHVzX0tVTklUX0ZBSUxVUkU7CisgICAgICAg
ICAgICApCisgICAgICAgIH0gZWxzZSB7CisgICAgICAgICAgICBxdW90ZSEoCisgICAgICAg
ICAgICAgICAgdXNlIDo6a2VybmVsOjprdW5pdDo6aXNfdGVzdF9yZXN1bHRfb2s7CisgICAg
ICAgICAgICAgICAga2VybmVsOjprdW5pdF9hc3NlcnQhKCN0ZXN0X3N0ciwgaXNfdGVzdF9y
ZXN1bHRfb2soI3Rlc3QoKSkpOworICAgICAgICAgICAgKQorICAgICAgICB9OwogICAgICAg
ICBwcm9jZXNzZWRfaXRlbXMucHVzaChwYXJzZV9xdW90ZSEgeworICAgICAgICAgICAgLy8g
UHJlcGVuZCBhbnkgYGNmZ2AgYXR0cmlidXRlcyBiZWZvcmUgdGhlIGZ1bmN0aW9uIGRlY2xh
cmF0aW9uIHRvIGFjdGl2YXRlIGl0IG9ubHkgaW4KKyAgICAgICAgICAgIC8vIGNhc2VzIHRo
ZSBjb25maWdzIGFyZSBvbgorICAgICAgICAgICAgIygjY2ZnX2F0dHJzKSoKICAgICAgICAg
ICAgIHVuc2FmZSBleHRlcm4gIkMiIGZuICNrdW5pdF93cmFwcGVyX2ZuX25hbWUoX3Rlc3Q6
ICptdXQgOjprZXJuZWw6OmJpbmRpbmdzOjprdW5pdCkgewotICAgICAgICAgICAgICAgICgq
X3Rlc3QpLnN0YXR1cyA9IDo6a2VybmVsOjpiaW5kaW5nczo6a3VuaXRfc3RhdHVzX0tVTklU
X1NLSVBQRUQ7Ci0KLSAgICAgICAgICAgICAgICAvLyBBcHBlbmQgYW55IGBjZmdgIGF0dHJp
YnV0ZXMgdGhlIHVzZXIgbWlnaHQgaGF2ZSB3cml0dGVuIG9uIHRoZWlyIHRlc3RzIHNvIHdl
Ci0gICAgICAgICAgICAgICAgLy8gZG9uJ3QgYXR0ZW1wdCB0byBjYWxsIHRoZW0gd2hlbiB0
aGV5IGFyZSBgY2ZnYCdkIG91dC4gQW4gZXh0cmEgYHVzZWAgaXMgdXNlZAotICAgICAgICAg
ICAgICAgIC8vIGhlcmUgdG8gcmVkdWNlIHRoZSBsZW5ndGggb2YgdGhlIGFzc2VydCBtZXNz
YWdlLgotICAgICAgICAgICAgICAgICMoI2NmZ19hdHRycykqCi0gICAgICAgICAgICAgICAg
ewotICAgICAgICAgICAgICAgICAgICAoKl90ZXN0KS5zdGF0dXMgPSA6Omtlcm5lbDo6Ymlu
ZGluZ3M6Omt1bml0X3N0YXR1c19LVU5JVF9TVUNDRVNTOwotICAgICAgICAgICAgICAgICAg
ICB1c2UgOjprZXJuZWw6Omt1bml0Ojppc190ZXN0X3Jlc3VsdF9vazsKLSAgICAgICAgICAg
ICAgICAgICAgYXNzZXJ0IShpc190ZXN0X3Jlc3VsdF9vaygjdGVzdCgpKSk7Ci0gICAgICAg
ICAgICAgICAgfQorICAgICAgICAgICAgICAgICgqX3Rlc3QpLnN0YXR1cyA9IDo6a2VybmVs
OjpiaW5kaW5nczo6a3VuaXRfc3RhdHVzX0tVTklUX1NVQ0NFU1M7CisgICAgICAgICAgICAg
ICAgI2Fzc2VydGlvbgogICAgICAgICAgICAgfQogICAgICAgICB9KTsKIAotICAgICAgICB0
ZXN0X2Nhc2VzLnB1c2gocXVvdGUhKAotICAgICAgICAgICAgOjprZXJuZWw6Omt1bml0Ojpr
dW5pdF9jYXNlKCN0ZXN0X2NzdHIsICNrdW5pdF93cmFwcGVyX2ZuX25hbWUpCi0gICAgICAg
ICkpOworICAgICAgICB0ZXN0X2Nhc2VzLnB1c2gocXVvdGUhKHsKKyAgICAgICAgICAgIGxl
dCBtdXQgY2FzZSA9IDo6a2VybmVsOjprdW5pdDo6a3VuaXRfY2FzZSgjdGVzdF9jc3RyLCAj
a3VuaXRfd3JhcHBlcl9mbl9uYW1lKTsKKyAgICAgICAgICAgIGNhc2UuYXR0ci5ydXN0X3No
b3VsZF9wYW5pYyA9ICNzaG91bGRfcGFuaWM7CisgICAgICAgICAgICBjYXNlCisgICAgICAg
IH0pKTsKKyAgICAgICAgdGVzdF9jYXNlc19jZmdzLnB1c2goY2ZnX2F0dHJzKTsKKyAgICAg
ICAgdGVzdF9jYXNlX251bWJlciArPSAxOwogICAgIH0KIAotICAgIGxldCBudW1fdGVzdHNf
cGx1c18xID0gdGVzdF9jYXNlcy5sZW4oKSArIDE7CisgICAgLy8gVGhpcyBkdW1teSBhcnJh
eSBpcyB1c2VkIHRvIGNhbGN1bGF0ZSB0aGUgZXhhY3QgbnVtYmVyIG9mIHRlc3RzIGNhc2Vz
IHRoYXQgYXJlIGFjdGl2ZQorICAgIC8vIGRlcGVuZGluZyBvbiB0aGVpciAjW2NmZyguLi4p
XSBhdHRyaWJ1dGUuCisgICAgcHJvY2Vzc2VkX2l0ZW1zLnB1c2gocGFyc2VfcXVvdGUhKAor
ICAgICAgICBjb25zdCBURVNUX0NBU0VTX0NPVU5UOiAmWygpXSA9ICZbIygjKCN0ZXN0X2Nh
c2VzX2NmZ3MpKiAoKSwpKiAoKV07CisgICAgKSk7CisKICAgICBwcm9jZXNzZWRfaXRlbXMu
cHVzaChwYXJzZV9xdW90ZSEgewotICAgICAgICBzdGF0aWMgbXV0IFRFU1RfQ0FTRVM6IFs6
Omtlcm5lbDo6YmluZGluZ3M6Omt1bml0X2Nhc2U7ICNudW1fdGVzdHNfcGx1c18xXSA9IFsK
LSAgICAgICAgICAgICMoI3Rlc3RfY2FzZXMsKSoKLSAgICAgICAgICAgIDo6cGluX2luaXQ6
Onplcm9lZCgpLAorICAgICAgICBzdGF0aWMgbXV0IFRFU1RfQ0FTRVM6IFs6Omtlcm5lbDo6
YmluZGluZ3M6Omt1bml0X2Nhc2U7IFRFU1RfQ0FTRVNfQ09VTlQubGVuKCldID0gWworICAg
ICAgICAgICAgIygjKCN0ZXN0X2Nhc2VzX2NmZ3MpKiB7ICN0ZXN0X2Nhc2VzIH0sKSoKKyAg
ICAgICAgICAgIDo6cGluX2luaXQ6Onplcm9lZCgpCiAgICAgICAgIF07CiAgICAgfSk7CisK
ICAgICBwcm9jZXNzZWRfaXRlbXMucHVzaChwYXJzZV9xdW90ZSEgewogICAgICAgICA6Omtl
cm5lbDo6a3VuaXRfdW5zYWZlX3Rlc3Rfc3VpdGUhKCN0ZXN0X3N1aXRlLCBURVNUX0NBU0VT
KTsKICAgICB9KTsKZGlmZiAtLWdpdCBhL3NjcmlwdHMvcnVzdGRvY190ZXN0X2dlbi5ycyBi
L3NjcmlwdHMvcnVzdGRvY190ZXN0X2dlbi5ycwppbmRleCA3NTRjNWFhZmNjZTQuLjAxMTI4
ZDhjNjJmOSAxMDA2NDQKLS0tIGEvc2NyaXB0cy9ydXN0ZG9jX3Rlc3RfZ2VuLnJzCisrKyBi
L3NjcmlwdHMvcnVzdGRvY190ZXN0X2dlbi5ycwpAQCAtMTI3LDYgKzEyNyw3IEBAIGZuIG1h
aW4oKSB7CiAKICAgICBsZXQgbXV0IHRlc3RzID0gU3RyaW5nOjpuZXcoKTsKICAgICBsZXQg
bXV0IGJvZHkgPSBTdHJpbmc6Om5ldygpOworICAgIGxldCBtdXQgd2FybmVkID0gZmFsc2U7
CiAgICAgbGV0IG11dCBsYXN0X2ZpbGUgPSBTdHJpbmc6Om5ldygpOwogICAgIGxldCBtdXQg
bnVtYmVyID0gMDsKICAgICBsZXQgbXV0IHZhbGlkX3BhdGhzOiBWZWM8UGF0aEJ1Zj4gPSBW
ZWM6Om5ldygpOwpAQCAtMTY4LDYgKzE2OSwzMyBAQCBmbiBtYWluKCkgewogICAgICAgICAg
ICAgLmNvdW50KCkKICAgICAgICAgICAgICsgMTsKIAorICAgICAgICAvLyBgcnVzdGRvY2Ag
bW92ZXMgdGhlIGNyYXRlLWxldmVsIGF0dHJpYnV0ZXMgKGAjIVsuLi5dYCkgb2YgdGhlIHRl
c3Qgb3V0IG9mIGl0cyBib2R5IGFuZAorICAgICAgICAvLyBwbGFjZXMgdGhlbSBiZWZvcmUg
YG1haW5gLCBhZnRlciBpdHMgb3duIGAjIVthbGxvdyh1bnVzZWQpXWAuIFN1YnRyYWN0IHRo
ZSBtb3ZlZCBsaW5lcywKKyAgICAgICAgLy8gc2luY2UgdGhlIHJlc3Qgb2YgdGhlIGJvZHkg
aXMgc2hpZnRlZCBieSB0aGF0IGFtb3VudCB3aXRoIHJlc3BlY3QgdG8gdGhlIG9yaWdpbmFs
IHNvdXJjZS4KKyAgICAgICAgLy8KKyAgICAgICAgLy8gT25seSBzaW5nbGUtbGluZSBhdHRy
aWJ1dGVzIGFyZSBoYW5kbGVkLiBJZiBgcnVzdGRvY2Agc3RvcHMgc3RhcnRpbmcgaXRzIG91
dHB1dCB3aXRoCisgICAgICAgIC8vIGAjIVthbGxvdyh1bnVzZWQpXWAsIHRoaXMgY29tcHV0
YXRpb24gbmVlZHMgdG8gYmUgcmV2aXNpdGVkLCBzbyB3YXJuIChvbmNlKSByYXRoZXIgdGhh
bgorICAgICAgICAvLyBzaWxlbnRseSByZXBvcnRpbmcgd3JvbmcgbGluZSBudW1iZXJzLCBi
dXQga2VlcCBnb2luZyBzaW5jZSB0aGUgdGVzdHMgdGhlbXNlbHZlcyBzdGlsbAorICAgICAg
ICAvLyB3b3JrLgorICAgICAgICBsZXQgaG9pc3RlZF9saW5lcyA9IGlmIGJvZHkuc3RhcnRz
X3dpdGgoIiMhW2FsbG93KHVudXNlZCldXG4iKSB7CisgICAgICAgICAgICBib2R5LmxpbmVz
KCkKKyAgICAgICAgICAgICAgICAudGFrZShib2R5X29mZnNldCAtIDEpCisgICAgICAgICAg
ICAgICAgLmZpbHRlcih8bGluZXwgbGluZS5zdGFydHNfd2l0aCgiIyFbIikpCisgICAgICAg
ICAgICAgICAgLmNvdW50KCkKKyAgICAgICAgICAgICAgICAtIDEKKyAgICAgICAgfSBlbHNl
IHsKKyAgICAgICAgICAgIGlmICF3YXJuZWQgeworICAgICAgICAgICAgICAgIGVwcmludGxu
ISgKKyAgICAgICAgICAgICAgICAgICAgIndhcm5pbmc6IGB7bmFtZX1gIGRvZXMgbm90IHN0
YXJ0IHdpdGggYCMhW2FsbG93KHVudXNlZCldYDogbGluZSBudW1iZXJzIFwKKyAgICAgICAg
ICAgICAgICAgICAgcmVwb3J0ZWQgYnkgZG9jdGVzdHMgbWF5IGJlIHdyb25nLCBwbGVhc2Ug
dXBkYXRlIFwKKyAgICAgICAgICAgICAgICAgICAgYHNjcmlwdHMvcnVzdGRvY190ZXN0X2dl
bi5yc2AuIgorICAgICAgICAgICAgICAgICk7CisgICAgICAgICAgICAgICAgd2FybmVkID0g
dHJ1ZTsKKyAgICAgICAgICAgIH0KKyAgICAgICAgICAgIDAKKyAgICAgICAgfTsKKyAgICAg
ICAgbGV0IGJvZHlfb2Zmc2V0ID0gYm9keV9vZmZzZXQgLSBob2lzdGVkX2xpbmVzOworCiAg
ICAgICAgIHVzZSBzdGQ6OmZtdDo6V3JpdGU7CiAgICAgICAgIHdyaXRlISgKICAgICAgICAg
ICAgIHRlc3RzLApkaWZmIC0tZ2l0IGEvc291bmQvc29jL2NvZGVjcy9jczM1bDU2LXNoYXJl
ZC10ZXN0LmMgYi9zb3VuZC9zb2MvY29kZWNzL2NzMzVsNTYtc2hhcmVkLXRlc3QuYwppbmRl
eCAzNGJiM2Q0NGI1MWYuLmNjZjVhZGI3Y2YyYSAxMDA2NDQKLS0tIGEvc291bmQvc29jL2Nv
ZGVjcy9jczM1bDU2LXNoYXJlZC10ZXN0LmMKKysrIGIvc291bmQvc29jL2NvZGVjcy9jczM1
bDU2LXNoYXJlZC10ZXN0LmMKQEAgLTg5OSwxMCArODk5LDEwIEBAIHN0YXRpYyBzdHJ1Y3Qg
a3VuaXRfY2FzZSBjczM1bDU2X3NoYXJlZF90ZXN0X2Nhc2VzW10gPSB7CiAJCQkgY3MzNWw1
Nl9zaGFyZWRfdGVzdF9ncGlvc19zZWxmdGVzdF9nZW5fcGFyYW1zKSwKIAlLVU5JVF9DQVNF
X1BBUkFNKGNzMzVsNTZfc2hhcmVkX3Rlc3RfZ2V0X29uY2hpcF9zcGVha2VyX2lkLAogCQkJ
IGNzMzVsNTZfc2hhcmVkX3Rlc3Rfb25jaGlwX3Nwa2lkX2dlbl9wYXJhbXMpLAotCUtVTklU
X0NBU0VfUEFSQU0oY3MzNWw1Nl9zaGFyZWRfdGVzdF9vbmNoaXBfc3BlYWtlcl9pZF9wYWRf
Y29uZmlnLAotCQkJIGNzMzVsNTZfc2hhcmVkX3Rlc3Rfb25jaGlwX3Nwa2lkX2dlbl9wYXJh
bXMpLAotCUtVTklUX0NBU0VfUEFSQU0oY3MzNWw1Nl9zaGFyZWRfdGVzdF9vbmNoaXBfc3Bl
YWtlcl9pZF9wYWRfY29uZmlnLAotCQkJIGNzMzVsNTZfc2hhcmVkX3Rlc3Rfb25jaGlwX3Nw
a2lkX3B1bGxfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUoY3MzNWw1
Nl9zaGFyZWRfdGVzdF9vbmNoaXBfc3BlYWtlcl9pZF9wYWRfY29uZmlnLAorCQkJCWNzMzVs
NTZfc2hhcmVkX3Rlc3Rfb25jaGlwX3Nwa2lkX2dlbl9wYXJhbXMpLAorCUtVTklUX0NBU0Vf
UEFSQU1fVU5JUVVFKGNzMzVsNTZfc2hhcmVkX3Rlc3Rfb25jaGlwX3NwZWFrZXJfaWRfcGFk
X2NvbmZpZywKKwkJCQljczM1bDU2X3NoYXJlZF90ZXN0X29uY2hpcF9zcGtpZF9wdWxsX2dl
bl9wYXJhbXMpLAogCUtVTklUX0NBU0VfUEFSQU0oY3MzNWw1Nl9zaGFyZWRfdGVzdF9zdGFz
aF9vbmNoaXBfc3BraWRfcGlucywKIAkJCSBjczM1bDU2X3NoYXJlZF90ZXN0X29uY2hpcF9z
cGtpZF9wdWxsX2dlbl9wYXJhbXMpLAogCUtVTklUX0NBU0UoY3MzNWw1Nl9zaGFyZWRfdGVz
dF9zdGFzaF9vbmNoaXBfc3BraWRfcGluc19yZWplY3RfaW52YWxpZCksCmRpZmYgLS1naXQg
YS9zb3VuZC9zb2MvY29kZWNzL3dtX2Fkc3BfZndfZmluZF90ZXN0LmMgYi9zb3VuZC9zb2Mv
Y29kZWNzL3dtX2Fkc3BfZndfZmluZF90ZXN0LmMKaW5kZXggYWU2ODZkYzRmYTk0Li4wYjJi
N2RiM2Y5ZjkgMTAwNjQ0Ci0tLSBhL3NvdW5kL3NvYy9jb2RlY3Mvd21fYWRzcF9md19maW5k
X3Rlc3QuYworKysgYi9zb3VuZC9zb2MvY29kZWNzL3dtX2Fkc3BfZndfZmluZF90ZXN0LmMK
QEAgLTEyMTksMjMgKzEyMTksMjMgQEAgS1VOSVRfQVJSQVlfUEFSQU0od21fYWRzcF9md19m
aW5kX3BpY2ssCiAJCSAgd21fYWRzcF9md19maW5kX3Rlc3RfcGFyYW1fZGVzYyk7CiAKIHN0
YXRpYyBzdHJ1Y3Qga3VuaXRfY2FzZSB3bV9hZHNwX2Z3X2ZpbmRfdGVzdF9jYXNlc1tdID0g
ewotCUtVTklUX0NBU0VfUEFSQU0od21fYWRzcF9md19maW5kX3Rlc3Rfc2VhcmNoX29yZGVy
LAotCQkJIHdtX2Fkc3BfZndfZmluZF9mdWxsX3NlYXJjaF9nZW5fcGFyYW1zKSwKKwlLVU5J
VF9DQVNFX1BBUkFNX1VOSVFVRSh3bV9hZHNwX2Z3X2ZpbmRfdGVzdF9zZWFyY2hfb3JkZXIs
CisJCQkJd21fYWRzcF9md19maW5kX2Z1bGxfc2VhcmNoX2dlbl9wYXJhbXMpLAogCi0JS1VO
SVRfQ0FTRV9QQVJBTSh3bV9hZHNwX2Z3X2ZpbmRfdGVzdF9zZWFyY2hfb3JkZXIsCi0JCQkg
d21fYWRzcF9md19maW5kX3N5c3RlbV9hbHNhbmFtZV9nZW5fcGFyYW1zKSwKKwlLVU5JVF9D
QVNFX1BBUkFNX1VOSVFVRSh3bV9hZHNwX2Z3X2ZpbmRfdGVzdF9zZWFyY2hfb3JkZXIsCisJ
CQkJd21fYWRzcF9md19maW5kX3N5c3RlbV9hbHNhbmFtZV9nZW5fcGFyYW1zKSwKIAotCUtV
TklUX0NBU0VfUEFSQU0od21fYWRzcF9md19maW5kX3Rlc3Rfc2VhcmNoX29yZGVyLAotCQkJ
IHdtX2Fkc3BfZndfZmluZF9zeXN0ZW1fZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJB
TV9VTklRVUUod21fYWRzcF9md19maW5kX3Rlc3Rfc2VhcmNoX29yZGVyLAorCQkJCXdtX2Fk
c3BfZndfZmluZF9zeXN0ZW1fZ2VuX3BhcmFtcyksCiAKLQlLVU5JVF9DQVNFX1BBUkFNKHdt
X2Fkc3BfZndfZmluZF90ZXN0X3NlYXJjaF9vcmRlciwKLQkJCSB3bV9hZHNwX2Z3X2ZpbmRf
YWxzYW5hbWVfZ2VuX3BhcmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUod21fYWRz
cF9md19maW5kX3Rlc3Rfc2VhcmNoX29yZGVyLAorCQkJCXdtX2Fkc3BfZndfZmluZF9hbHNh
bmFtZV9nZW5fcGFyYW1zKSwKIAotCUtVTklUX0NBU0VfUEFSQU0od21fYWRzcF9md19maW5k
X3Rlc3Rfc2VhcmNoX29yZGVyLAotCQkJIHdtX2Fkc3BfZndfZmluZF9ub3F1YWxfZ2VuX3Bh
cmFtcyksCisJS1VOSVRfQ0FTRV9QQVJBTV9VTklRVUUod21fYWRzcF9md19maW5kX3Rlc3Rf
c2VhcmNoX29yZGVyLAorCQkJCXdtX2Fkc3BfZndfZmluZF9ub3F1YWxfZ2VuX3BhcmFtcyks
CiAKLQlLVU5JVF9DQVNFX1BBUkFNKHdtX2Fkc3BfZndfZmluZF90ZXN0X3NlYXJjaF9vcmRl
ciwKLQkJCSB3bV9hZHNwX2Z3X2ZpbmRfbm9ybWFsaXphdGlvbl9nZW5fcGFyYW1zKSwKKwlL
VU5JVF9DQVNFX1BBUkFNX1VOSVFVRSh3bV9hZHNwX2Z3X2ZpbmRfdGVzdF9zZWFyY2hfb3Jk
ZXIsCisJCQkJd21fYWRzcF9md19maW5kX25vcm1hbGl6YXRpb25fZ2VuX3BhcmFtcyksCiAK
IAlLVU5JVF9DQVNFX1BBUkFNKHdtX2Fkc3BfZndfZmluZF90ZXN0X3BpY2tfZmlsZSwKIAkJ
CSB3bV9hZHNwX2Z3X2ZpbmRfcGlja19nZW5fcGFyYW1zKSwKZGlmZiAtLWdpdCBhL3Rvb2xz
L3Rlc3Rpbmcva3VuaXQvY29uZmlncy9hbGxfdGVzdHMuY29uZmlnIGIvdG9vbHMvdGVzdGlu
Zy9rdW5pdC9jb25maWdzL2FsbF90ZXN0cy5jb25maWcKaW5kZXggMzFlOTMwYTBmYjY5Li4y
ZTk1ZGIwNzZhMjYgMTAwNjQ0Ci0tLSBhL3Rvb2xzL3Rlc3Rpbmcva3VuaXQvY29uZmlncy9h
bGxfdGVzdHMuY29uZmlnCisrKyBiL3Rvb2xzL3Rlc3Rpbmcva3VuaXQvY29uZmlncy9hbGxf
dGVzdHMuY29uZmlnCkBAIC02MSwzICs2MSw1IEBAIENPTkZJR19TTkQ9eQogQ09ORklHX1NO
RF9TT0M9eQogQ09ORklHX1NORF9TT0NfVE9QT0xPR1lfQlVJTEQ9eQogQ09ORklHX1NORF9T
T0NfQ1MzNUw1Nl9JMkM9eQorCitDT05GSUdfUE9XRVJfU0VRVUVOQ0lORz15CmRpZmYgLS1n
aXQgYS90b29scy90ZXN0aW5nL2t1bml0L2t1bml0LnB5IGIvdG9vbHMvdGVzdGluZy9rdW5p
dC9rdW5pdC5weQppbmRleCA5MWQyMzRhYzNiNTcuLjZkYjA5MTQ0ZDdjZiAxMDA3NTUKLS0t
IGEvdG9vbHMvdGVzdGluZy9rdW5pdC9rdW5pdC5weQorKysgYi90b29scy90ZXN0aW5nL2t1
bml0L2t1bml0LnB5CkBAIC0xMDksOCArMTA5LDEyIEBAIGRlZiBjb25maWdfYW5kX2J1aWxk
X3Rlc3RzKGxpbnV4OiBrdW5pdF9rZXJuZWwuTGludXhTb3VyY2VUcmVlLAogCiAJcmV0dXJu
IGJ1aWxkX3Rlc3RzKGxpbnV4LCByZXF1ZXN0KQogCi1kZWYgX2xpc3RfdGVzdHMobGludXg6
IGt1bml0X2tlcm5lbC5MaW51eFNvdXJjZVRyZWUsIHJlcXVlc3Q6IEt1bml0RXhlY1JlcXVl
c3QpIC0+IExpc3Rbc3RyXToKLQlhcmdzID0gWydrdW5pdC5hY3Rpb249bGlzdCddCitjbGFz
cyBMaXN0RXJyb3IoRXhjZXB0aW9uKToKKwkiIiJSZXByZXNlbnRzIGFuIGVycm9yIGZyb20g
dGhlIGtlcm5lbCB3aGlsZSBsaXN0aW5nIHRlc3RzLiIiIgorCisKK2RlZiBfcnVuX2xpc3Rf
YWN0aW9uKGxpbnV4OiBrdW5pdF9rZXJuZWwuTGludXhTb3VyY2VUcmVlLCByZXF1ZXN0OiBL
dW5pdEV4ZWNSZXF1ZXN0LCBhY3Rpb246IHN0cikgLT4gTGlzdFtzdHJdOgorCWFyZ3MgPSBb
J2t1bml0LmFjdGlvbj0nICsgYWN0aW9uXQogCiAJaWYgcmVxdWVzdC5rZXJuZWxfYXJnczoK
IAkJYXJncy5leHRlbmQocmVxdWVzdC5rZXJuZWxfYXJncykKQEAgLTEyMSwzMSArMTI1LDM0
IEBAIGRlZiBfbGlzdF90ZXN0cyhsaW51eDoga3VuaXRfa2VybmVsLkxpbnV4U291cmNlVHJl
ZSwgcmVxdWVzdDogS3VuaXRFeGVjUmVxdWVzdCkKIAkJCSAgIGZpbHRlcj1yZXF1ZXN0LmZp
bHRlciwKIAkJCSAgIGZpbHRlcl9hY3Rpb249cmVxdWVzdC5maWx0ZXJfYWN0aW9uLAogCQkJ
ICAgYnVpbGRfZGlyPXJlcXVlc3QuYnVpbGRfZGlyKQotCWxpbmVzID0ga3VuaXRfcGFyc2Vy
LmV4dHJhY3RfdGFwX2xpbmVzKG91dHB1dCkKKwlzdHJlYW0gPSBrdW5pdF9wYXJzZXIuZXh0
cmFjdF90YXBfbGluZXMob3V0cHV0KQorCWxpbmVzID0gW10gICMgdHlwZTogTGlzdFtzdHJd
CisJZXJyb3JzID0gW10gICMgdHlwZTogTGlzdFtzdHJdCisJd2hpbGUgc3RyZWFtOgorCQls
aW5lID0gc3RyZWFtLnBvcCgpCisJCW1hdGNoID0ga3VuaXRfcGFyc2VyLkVYRUNVVE9SX0VS
Uk9SLnNlYXJjaChsaW5lKQorCQlpZiBtYXRjaDoKKwkJCWVycm9ycy5hcHBlbmQobWF0Y2gu
Z3JvdXAoMCkuc3RyaXAoKSkKKwkJZWxzZToKKwkJCWxpbmVzLmFwcGVuZChsaW5lKQorCisJ
IyBUaGUgZXhlY3V0b3IgcmVwb3J0cyBhIGJhZCBmaWx0ZXIgb3IgYWN0aW9uIGluc3RlYWQg
b2YgbGlzdGluZy4KKwlpZiBlcnJvcnM6CisJCXJhaXNlIExpc3RFcnJvcignXG4nLmpvaW4o
ZXJyb3JzKSkKKwlpZiBub3QgbGluZXM6CisJCXJhaXNlIExpc3RFcnJvcignQ291bGQgbm90
IGZpbmQgYW55IEtUQVAgb3V0cHV0LiBEaWQgYW55IEtVbml0IHRlc3RzIHJ1bj8nKQorCiAJ
IyBIYWNrISBEcm9wIHRoZSBkdW1teSBUQVAgdmVyc2lvbiBoZWFkZXIgdGhhdCB0aGUgZXhl
Y3V0b3IgcHJpbnRzIG91dC4KLQlsaW5lcy5wb3AoKQorCXJldHVybiBsaW5lc1sxOl0KKwor
ZGVmIF9saXN0X3Rlc3RzKGxpbnV4OiBrdW5pdF9rZXJuZWwuTGludXhTb3VyY2VUcmVlLCBy
ZXF1ZXN0OiBLdW5pdEV4ZWNSZXF1ZXN0KSAtPiBMaXN0W3N0cl06CisJbGluZXMgPSBfcnVu
X2xpc3RfYWN0aW9uKGxpbnV4LCByZXF1ZXN0LCAnbGlzdCcpCiAKIAkjIEZpbHRlciBvdXQg
YW55IGV4dHJhbmVvdXMgbm9uLXRlc3Qgb3V0cHV0IHRoYXQgbWlnaHQgaGF2ZSBnb3R0ZW4g
bWl4ZWQgaW4uCiAJcmV0dXJuIFtsIGZvciBsIGluIGxpbmVzIGlmIHJlLm1hdGNoKHInXlte
XHMuXStcLlteXHMuXSskJywgbCldCiAKIGRlZiBfbGlzdF90ZXN0c19hdHRyKGxpbnV4OiBr
dW5pdF9rZXJuZWwuTGludXhTb3VyY2VUcmVlLCByZXF1ZXN0OiBLdW5pdEV4ZWNSZXF1ZXN0
KSAtPiBJdGVyYWJsZVtzdHJdOgotCWFyZ3MgPSBbJ2t1bml0LmFjdGlvbj1saXN0X2F0dHIn
XQotCi0JaWYgcmVxdWVzdC5rZXJuZWxfYXJnczoKLQkJYXJncy5leHRlbmQocmVxdWVzdC5r
ZXJuZWxfYXJncykKLQotCW91dHB1dCA9IGxpbnV4LnJ1bl9rZXJuZWwoYXJncz1hcmdzLAot
CQkJICAgdGltZW91dD1yZXF1ZXN0LnRpbWVvdXQsCi0JCQkgICBmaWx0ZXJfZ2xvYj1yZXF1
ZXN0LmZpbHRlcl9nbG9iLAotCQkJICAgZmlsdGVyPXJlcXVlc3QuZmlsdGVyLAotCQkJICAg
ZmlsdGVyX2FjdGlvbj1yZXF1ZXN0LmZpbHRlcl9hY3Rpb24sCi0JCQkgICBidWlsZF9kaXI9
cmVxdWVzdC5idWlsZF9kaXIpCi0JbGluZXMgPSBrdW5pdF9wYXJzZXIuZXh0cmFjdF90YXBf
bGluZXMob3V0cHV0KQotCSMgSGFjayEgRHJvcCB0aGUgZHVtbXkgVEFQIHZlcnNpb24gaGVh
ZGVyIHRoYXQgdGhlIGV4ZWN1dG9yIHByaW50cyBvdXQuCi0JbGluZXMucG9wKCkKLQotCSMg
RmlsdGVyIG91dCBhbnkgZXh0cmFuZW91cyBub24tdGVzdCBvdXRwdXQgdGhhdCBtaWdodCBo
YXZlIGdvdHRlbiBtaXhlZCBpbi4KLQlyZXR1cm4gbGluZXMKKwlyZXR1cm4gX3J1bl9saXN0
X2FjdGlvbihsaW51eCwgcmVxdWVzdCwgJ2xpc3RfYXR0cicpCiAKIGRlZiBfc3VpdGVzX2Zy
b21fdGVzdF9saXN0KHRlc3RzOiBMaXN0W3N0cl0pIC0+IExpc3Rbc3RyXToKIAkiIiJFeHRy
YWN0cyBhbGwgdGhlIHN1aXRlcyBmcm9tIGFuIG9yZGVyZWQgbGlzdCBvZiB0ZXN0cy4iIiIK
QEAgLTE2MCw2ICsxNjcsMTQgQEAgZGVmIF9zdWl0ZXNfZnJvbV90ZXN0X2xpc3QodGVzdHM6
IExpc3Rbc3RyXSkgLT4gTGlzdFtzdHJdOgogCXJldHVybiBzdWl0ZXMKIAogZGVmIGV4ZWNf
dGVzdHMobGludXg6IGt1bml0X2tlcm5lbC5MaW51eFNvdXJjZVRyZWUsIHJlcXVlc3Q6IEt1
bml0RXhlY1JlcXVlc3QpIC0+IEt1bml0UmVzdWx0OgorCXRyeToKKwkJcmV0dXJuIF9leGVj
X3Rlc3RzKGxpbnV4LCByZXF1ZXN0KQorCWV4Y2VwdCBMaXN0RXJyb3IgYXMgZToKKwkJZm9y
IGxpbmUgaW4gc3RyKGUpLnNwbGl0bGluZXMoKToKKwkJCXN0ZG91dC5wcmludF93aXRoX3Rp
bWVzdGFtcChzdGRvdXQucmVkKCdbRVJST1JdICcpICsgbGluZSkKKwkJcmV0dXJuIEt1bml0
UmVzdWx0KHN0YXR1cz1LdW5pdFN0YXR1cy5URVNUX0ZBSUxVUkUsIGVsYXBzZWRfdGltZT0w
LjApCisKK2RlZiBfZXhlY190ZXN0cyhsaW51eDoga3VuaXRfa2VybmVsLkxpbnV4U291cmNl
VHJlZSwgcmVxdWVzdDogS3VuaXRFeGVjUmVxdWVzdCkgLT4gS3VuaXRSZXN1bHQ6CiAJZmls
dGVyX2dsb2JzID0gW3JlcXVlc3QuZmlsdGVyX2dsb2JdCiAJaWYgcmVxdWVzdC5saXN0X3Rl
c3RzOgogCQlvdXRwdXQgPSBfbGlzdF90ZXN0cyhsaW51eCwgcmVxdWVzdCkKZGlmZiAtLWdp
dCBhL3Rvb2xzL3Rlc3Rpbmcva3VuaXQva3VuaXRfanVuaXQucHkgYi90b29scy90ZXN0aW5n
L2t1bml0L2t1bml0X2p1bml0LnB5CmluZGV4IDM2MjIwNzAzNThlNy4uZmFjOGRhMWU5YWUw
IDEwMDY0NAotLS0gYS90b29scy90ZXN0aW5nL2t1bml0L2t1bml0X2p1bml0LnB5CisrKyBi
L3Rvb2xzL3Rlc3Rpbmcva3VuaXQva3VuaXRfanVuaXQucHkKQEAgLTQsMTMgKzQsMTMgQEAK
ICMKICMgQ29weXJpZ2h0IChDKSAyMDI2LCBHb29nbGUgTExDIGFuZCBEYXZpZCBHb3cuCiAK
LWZyb20geG1sLnNheC5zYXh1dGlscyBpbXBvcnQgcXVvdGVhdHRyLCBYTUxHZW5lcmF0b3IK
IGltcG9ydCB4bWwuZXRyZWUuRWxlbWVudFRyZWUgYXMgRVQKIGZyb20ga3VuaXRfcGFyc2Vy
IGltcG9ydCBUZXN0LCBUZXN0U3RhdHVzCiBmcm9tIHR5cGluZyBpbXBvcnQgT3B0aW9uYWwK
IAogIyBHZXQgYSBzdHJpbmcgcmVwcmVzZW50aW5nIGEgdGVzIHN1aXRlIChpbmNsdWRpbmcg
c3VidGVzdHMpIGluIEpVbml0IFhNTAotZGVmIGdldF90ZXN0X3N1aXRlKHRlc3Q6IFRlc3Qs
IHBhcmVudDogT3B0aW9uYWxbRVQuRWxlbWVudF0pIC0+IEVULkVsZW1lbnQ6CitkZWYgZ2V0
X3Rlc3Rfc3VpdGUodGVzdDogVGVzdCwgcGFyZW50OiBPcHRpb25hbFtFVC5FbGVtZW50XSwg
bmFtZV9wcmVmaXg6IHN0ciA9ICcnKSAtPiBFVC5FbGVtZW50OgorCWNsYXNzbmFtZSA9IGYn
e25hbWVfcHJlZml4fS57dGVzdC5uYW1lfScgaWYgbmFtZV9wcmVmaXggZWxzZSB0ZXN0Lm5h
bWUKIAlzdWl0ZV9hdHRycyA9IHsKIAkJJ25hbWUnOiB0ZXN0Lm5hbWUsCiAJCSd0ZXN0cyc6
IHN0cih0ZXN0LmNvdW50cy50b3RhbCgpKSwKQEAgLTI2LDkgKzI2LDEyIEBAIGRlZiBnZXRf
dGVzdF9zdWl0ZSh0ZXN0OiBUZXN0LCBwYXJlbnQ6IE9wdGlvbmFsW0VULkVsZW1lbnRdKSAt
PiBFVC5FbGVtZW50OgogCiAJZm9yIHN1YnRlc3QgaW4gdGVzdC5zdWJ0ZXN0czoKIAkJaWYg
c3VidGVzdC5zdWJ0ZXN0czoKLQkJCWdldF90ZXN0X3N1aXRlKHN1YnRlc3QsIHRlc3Rfc3Vp
dGVfZWxlbWVudCkKKwkJCWdldF90ZXN0X3N1aXRlKHN1YnRlc3QsIHRlc3Rfc3VpdGVfZWxl
bWVudCwgY2xhc3NuYW1lKQogCQkJY29udGludWUKLQkJdGVzdF9jYXNlX2VsZW1lbnQgPSBF
VC5TdWJFbGVtZW50KHRlc3Rfc3VpdGVfZWxlbWVudCwgJ3Rlc3RjYXNlJywgeyduYW1lJzog
c3VidGVzdC5uYW1lfSkKKwkJdGVzdF9jYXNlX2VsZW1lbnQgPSBFVC5TdWJFbGVtZW50KHRl
c3Rfc3VpdGVfZWxlbWVudCwgJ3Rlc3RjYXNlJywgeworCQkJJ25hbWUnOiBzdWJ0ZXN0Lm5h
bWUsCisJCQknY2xhc3NuYW1lJzogY2xhc3NuYW1lLAorCQl9KQogCQlpZiBzdWJ0ZXN0LnN0
YXR1cyA9PSBUZXN0U3RhdHVzLkZBSUxVUkU6CiAJCQlFVC5TdWJFbGVtZW50KHRlc3RfY2Fz
ZV9lbGVtZW50LCAnZmFpbHVyZScsIHt9KS50ZXh0ID0gJ1Rlc3QgRmFpbGVkJwogCQllbGlm
IHN1YnRlc3Quc3RhdHVzID09IFRlc3RTdGF0dXMuU0tJUFBFRDoKZGlmZiAtLWdpdCBhL3Rv
b2xzL3Rlc3Rpbmcva3VuaXQva3VuaXRfdG9vbF90ZXN0LnB5IGIvdG9vbHMvdGVzdGluZy9r
dW5pdC9rdW5pdF90b29sX3Rlc3QucHkKaW5kZXggODVhZTIxNzU0YmRmLi4xMWI4ZjZkYzg4
YWUgMTAwNzU1Ci0tLSBhL3Rvb2xzL3Rlc3Rpbmcva3VuaXQva3VuaXRfdG9vbF90ZXN0LnB5
CisrKyBiL3Rvb2xzL3Rlc3Rpbmcva3VuaXQva3VuaXRfdG9vbF90ZXN0LnB5CkBAIC0xOCw2
ICsxOCw3IEBAIGltcG9ydCBvcwogaW1wb3J0IHNpZ25hbAogaW1wb3J0IHN1YnByb2Nlc3MK
IGltcG9ydCBzeXMKK2ltcG9ydCB4bWwuZXRyZWUuRWxlbWVudFRyZWUgYXMgRVQKIGZyb20g
dHlwaW5nIGltcG9ydCBJdGVyYWJsZQogCiBpbXBvcnQga3VuaXRfY29uZmlnCkBAIC03MjUs
NiArNzI2LDE5IEBAIGNsYXNzIEtVbml0SlVuaXRUZXN0KHVuaXR0ZXN0LlRlc3RDYXNlKToK
IAkJc2VsZi5hc3NlcnRUcnVlKCJ0ZXN0cz1cIjBcIiIgaW4gcmVzdWx0KQogCQlzZWxmLmFz
c2VydEZhbHNlKCJ0ZXN0Y2FzZSIgaW4gcmVzdWx0KQogCisJZGVmIHRlc3RfbmVzdGVkX3Rl
c3RfY2xhc3NuYW1lc19qdW5pdChzZWxmKToKKwkJcmVzdWx0ID0gc2VsZi5fanVuaXRfc3Ry
aW5nKCd0ZXN0X2lzX3Rlc3RfcGFzc2VkLWFsbF9wYXNzZWRfbmVzdGVkLmxvZycpCisJCXRl
c3RjYXNlcyA9IEVULmZyb21zdHJpbmcocmVzdWx0KS5pdGVyKCd0ZXN0Y2FzZScpCisJCXNl
bGYuYXNzZXJ0RXF1YWwoWworCQkJKCdtYWluLnN5c2N0bF90ZXN0JywgJ3N5c2N0bF90ZXN0
X2RvaW50dmVjX251bGxfdGJsX2RhdGEnKSwKKwkJCSgnbWFpbi5zeXNjdGxfdGVzdC5leGFt
cGxlJywgJ2V4YW1wbGVfc2ltcGxlX3Rlc3QnKSwKKwkJCSgnbWFpbi5zeXNjdGxfdGVzdC5l
eGFtcGxlJywgJ2V4YW1wbGVfbW9ja190ZXN0JyksCisJCQkoJ21haW4uc3lzY3RsX3Rlc3Qn
LCAnc3lzY3RsX3Rlc3RfZG9pbnR2ZWNfdGFibGVfbGVuX2lzX3plcm8nKSwKKwkJCSgnbWFp
bi5zeXNjdGxfdGVzdCcsICdzeXNjdGxfdGVzdF9kb2ludHZlY190YWJsZV9yZWFkX2J1dF9w
b3NpdGlvbl9zZXQnKSwKKwkJCSgnbWFpbi5leGFtcGxlJywgJ2V4YW1wbGVfc2ltcGxlX3Rl
c3QnKSwKKwkJCSgnbWFpbi5leGFtcGxlJywgJ2V4YW1wbGVfbW9ja190ZXN0JyksCisJCV0s
IFsoY2FzZS5nZXQoJ2NsYXNzbmFtZScpLCBjYXNlLmdldCgnbmFtZScpKSBmb3IgY2FzZSBp
biB0ZXN0Y2FzZXNdKQorCiAKIGNsYXNzIEtVbml0TWFpblRlc3QodW5pdHRlc3QuVGVzdENh
c2UpOgogCWRlZiBzZXRVcChzZWxmKToKQEAgLTk5MSw2ICsxMDA1LDI0IEBAIGNsYXNzIEtV
bml0TWFpblRlc3QodW5pdHRlc3QuVGVzdENhc2UpOgogCQkJCSAgICAga3VuaXQuS3VuaXRF
eGVjUmVxdWVzdChOb25lLCBOb25lLCBOb25lLCBGYWxzZSwgRmFsc2UsICcua3VuaXQnLCAz
MDAsICdzdWl0ZSonLCAnJywgTm9uZSwgTm9uZSwgJ3N1aXRlJywgRmFsc2UsIEZhbHNlLCBG
YWxzZSkpCiAJCXNlbGYuYXNzZXJ0RXF1YWwoZ290LCB3YW50KQogCisJZGVmIHRlc3RfbGlz
dF90ZXN0c19leGVjdXRvcl9lcnJvcihzZWxmKToKKwkJc2VsZi5saW51eF9zb3VyY2VfbW9j
ay5ydW5fa2VybmVsLnJldHVybl92YWx1ZSA9IFsKKwkJCSdbICAgIDAuMTAwMDAwXSBrdW5p
dCBleGVjdXRvcjogYXR0cmlidXRlIG5vdCBmb3VuZDogbm9zdWNoYXR0cj0xJywKKwkJCSdb
ICAgIDAuMTAwMDAwXSBrdW5pdCBleGVjdXRvcjogZXJyb3IgZmlsdGVyaW5nIHN1aXRlczog
LTIyJ10KKworCQl3aXRoIHNlbGYuYXNzZXJ0UmFpc2VzKFN5c3RlbUV4aXQpIGFzIGU6CisJ
CQlrdW5pdC5tYWluKFsnZXhlYycsICctLWxpc3RfdGVzdHMnXSkKKwkJc2VsZi5hc3NlcnRF
cXVhbChlLmV4Y2VwdGlvbi5jb2RlLCAxKQorCQlzZWxmLnByaW50X21vY2suYXNzZXJ0X2Fu
eV9jYWxsKFN0ckNvbnRhaW5zKCdhdHRyaWJ1dGUgbm90IGZvdW5kOiBub3N1Y2hhdHRyPTEn
KSkKKworCWRlZiB0ZXN0X2xpc3RfdGVzdHNfbm9fb3V0cHV0KHNlbGYpOgorCQlzZWxmLmxp
bnV4X3NvdXJjZV9tb2NrLnJ1bl9rZXJuZWwucmV0dXJuX3ZhbHVlID0gW10KKworCQl3aXRo
IHNlbGYuYXNzZXJ0UmFpc2VzKFN5c3RlbUV4aXQpIGFzIGU6CisJCQlrdW5pdC5tYWluKFsn
ZXhlYycsICctLWxpc3Rfc3VpdGVzJ10pCisJCXNlbGYuYXNzZXJ0RXF1YWwoZS5leGNlcHRp
b24uY29kZSwgMSkKKwkJc2VsZi5wcmludF9tb2NrLmFzc2VydF9hbnlfY2FsbChTdHJDb250
YWlucygnQ291bGQgbm90IGZpbmQgYW55IEtUQVAgb3V0cHV0JykpCisKIAlAbW9jay5wYXRj
aC5vYmplY3Qoa3VuaXQsICdfbGlzdF90ZXN0cycpCiAJZGVmIHRlc3RfcnVuX2lzb2xhdGVk
X2J5X3N1aXRlKHNlbGYsIG1vY2tfdGVzdHMpOgogCQltb2NrX3Rlc3RzLnJldHVybl92YWx1
ZSA9IFsnc3VpdGUudGVzdDEnLCAnc3VpdGUudGVzdDInLCAnc3VpdGUyLnRlc3QxJ10K

--------------skNm202pQITxzGYUtYkIAXdM--
