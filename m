Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964445;
	b=ts0tadGywdiZY/RfEcvZQps9q1eIo8xTltA+ABBcuxgkzAUTnnQL2LJzbLyjKICAOJrW
	 AC7DjvF2G9miUAMZszV5+aJmlgHYOtyMpWuLqOYHU166Q2nVdvfAb5z8Xy2UljX0ybCLI
	 Mu4Lcctm3feEPAhlfDQLOq8gmkW21U6mQt84ke0WEY9S8qfqVO7sHcQ8x7PmHU/iawGZo
	 7JtyOQk1GulNWd3+QZHwQqUTJsBuiZfIEHG3RLz1RjI9BufBKD9j9WoojKEcwiX9MWkjR
	 b0EJ5j9ROKW0fjvhyyiNdA8TTOLjEL4ufIPpYjnUjGlwNuO7TIRPiEV21n17iwDBPQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
	b=erYDcx4EsbdRhnXb2f+kT0aUQFADxrNvTbX/woYFl5tCjMUYlLDj83iXVFlEK2BK13Qt
	 AGycY7/NIbAYY/U+/0I6tN8SqcJ+V0qJDBEjZsriTumTNKYg79cM4NZCBTqf//OB6+uWA
	 /MFJSniIvS8y3bPHtFf/FYlckypsD2nzrUWIk7IQtgeYkHenvk5h5F46wBNdrmKHfGCx2
	 QAmfovlbSkD5Lc74sfWj36GDZpoKsY+F0Rjg/NI4mjCq1BIyL4f1v88LZyrpYUYFyKyLR
	 wPMVbZYC/OyN8wT0elO/V/wbgISJweMR2rWUKX9jSVrPKQT5MnA6xEb3qVQlTSFe85g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks3gnyvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C7F606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 04:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks3gnyvj
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ceef2408so80962866b.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:47:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964443; cv=none;
        d=google.com; s=arc-20260327;
        b=oQmVXptwwSUOo/GUc/V1yGMnvvGpYKAC3QW5c6QWEmE+SRDrHD7LAazFmvhRo9nEIQ
         JnGU8x3TEesvTdJ5R0TEQ+EVhwzKdT7Zli+r01eZX0HUH6RRttFikvtiWKIYWJl5kuRS
         c8Rg3zsLynnU+bkkzY+Wg99kkc0LQBt3NO963z1FijcuxL8/lWwPJgbYsFpo2fgJjZp3
         TXO5YHoNPtRAhG4tQGnj1K9sl2fW0FZCkp93BxWBXIqX8M8wj9pvHg92HfElKjCkoxZc
         3H1zJiv5p0HjnJCT8+mKe2tt4/nsTeoaheXucQNyEaXuI59rdlP1P4h1f3VxYU674PNm
         dhKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        fh=RVzfYKe3rRnDpttbDa9ggq6K9kCPo3py//e07Vmocp0=;
        b=qCANWfuB77Tklg6y+13kBDML5j15uUeCAS4xgsIUE5nnuCWbcFTEUD8iQY/wXATHfU
         DKdtD6D+0eGN3YrS8vdt0UCRmLL2Xx/vyZDQ4hlXpl/YEMcZ/Wj+uF2s2tqKfZhxN8dW
         KxsGmjZxKCcCMfG7dyQ8X+Wgn86PNSLDa5kIERmbyVrCndpe0SVv1b482+itkghMi53M
         PAG5AtWyzcgx0oQ4FEBR0ewNYOPDzE5Aq0Sv9Wh50Wi3F0KqUwlDOqPZB6jQLAsgXwRR
         mWeY4pJhjL8N1ZDwaCfIm6ji4w1oOtcQ2zjPiRyJ7fvOWAX/cdzNJ8NK5ikXWSiL7/RY
         OqUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964443; x=1797569243; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        b=ks3gnyvjl6Q+710rDCWNDuWUCLTNfiqKBYud/vHlZNINnMMPJUfKVM9Qs6T6qi+1Xp
         jy6s9cXgiIhOekS1wU1fyvGfgIMlc2r5tUzV2YqyXZJr3zR3+6AW4+ZhIAWFMpJ6DB5g
         ryvVfSLZQQNZTdZvjAphwhhf5KoLG73XSFIqbkq1lSF1/itlYz7KPJKqtBjB/NRqP07P
         /6PYlnRpK3JlmRxsyf2NgvZp10AsTWxsQD1iIMaDskzhV4RFKLlFIUPRRh7k+GfURF4N
         +CPQTgAUnxrBaVjgdTte1meLfSReBA3F/8B1ig62y12M7cX/dDZGzktrucdw9zycayO/
         rg1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964443; x=1797569243;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        b=ycK9FN+tBFFFv01WPt0m4+WLF2g9WLE2l0CutDEcuO655ZT58nZM9Njfo8VkRtMAdn
         JtIykRjylhfz6uJOLZIfNAZIgnzY3p6TkUlI9KNOluTnjaGyYjt4Ez1Pd6pRN2cCXfnA
         g5xJpwzn8pEoXnb5sup06zLrLmYyp0q3ClQdNscVXBuM9msPdlg4OJLoNDDa2EYkPChg
         rrZES0tyin6sLRO0gcWuDpirTZ7cNzN7VIKygc921KxIvwCKfONGNu4tMLduUt1CXWGj
         OnHlgl4LvSstfpTrE+oUhgrVEjra1mbj7GhT1dZ3gpa0ABJLIyWxhNc0QM0yixIhiDst
         P/DQ==
X-Forwarded-Encrypted: i=1; AL+hErE44LwwPfWUL3wJml0oLwEcuIYUoEk2dxEKW8A5hBroxuI3zz7EVAF4B+wg96rYuugXzj5A2y7ErS55GnLZric=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fQw400VbCeqHS/kGkX+MAQz4TR7EM9iUU21bI0itDN4gndkm5
	czOmgUDImZK/eUSWi6YR6Iu1JCSy3siDvlQFIAZtV2+1VFjdMA0geJ78+Z6FJfFDs/I6nSza7Vw
	ePiOUjx2NygMSrs8CR32W/6fiI4Y2FTk=
X-Gm-Gg: AZFdTZfpDHfjH1XFIHo0xSz7ztaox9mhC6/3K7pW3eFTY92HhlLshPDUrDiTmu+ju1H
	LxEP+/DDSRvWt2SrOKOIk4rPpfrApC4rw354wG8JY23R9T7auEgecg+fE7aD3qSt7dbOXUUk5PV
	Hr230MTAOmEcb+v2OstiLOrJF2NijfbJ56p0npAEcBl0tHkhovhzoIMol0vGGUqdQPDIUDLr1G8
	Am4xgtHmj+pYYderb63UstqtNs9NlsaDd2l8+6rXbQfvgqOHZNjlhuqbKUNlt7nr+tRdQjWu0tB
	645JnMLOi/ix+ub9Gdsd3ANgTf2zoNJ4pNb9RCGkLElHddralIZEMOPaQ/ToTK9y1YZtMT/fya6
	pPf1O1LKJbl2poQeZ/1RUru+QWrkNMp633bs=
X-Received: by 2002:a17:907:1c9f:b0:c55:90dd:4ab0 with SMTP id
 a640c23a62f3a-c55d0cc2d9emr77363366b.1.1796964443122; Thu, 10 Dec 2026
 20:47:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 20:47:22 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suchen Zhang <suz62063@gmail.com>
Date: Thu, 10 Dec 2026 20:47:22 -0800
X-Gm-Features: Aa3M54oHwENjX58uQnw4eseSwD0OGT-rnVvWkd2KI-bzDCJKDuYYsUkhwTZXFwk
Message-ID: <CA+DUw0x7e99E6G4qF4gM5dPRGNz0Ufm5Pnn+bdSp5nj9qjn6QA@mail.gmail.com>
Subject: [PATCH v2] selftests/exec: report binfmt_script failures via exit status
To: Kees Cook <kees@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

binfmt_script.py prints a TAP plan, per-case results and a "# Totals"
line, but it always exits with status 0. The kselftest runner decides
pass or fail from the exit status, so a failing case is reported as
"ok" for the whole binfmt_script.py test.

The failure counter is also assigned rather than incremented, so the
"# Totals" line reports at most one failure no matter how many cases
fail.

Increment fail_num on every failing case and exit with status 1 when
any case failed.

Fixes: 99f5819bee67 ("selftests/exec: binfmt_script: Add the overall
result line according to TAP")

Signed-off-by: Suchen Zhang <suz62063@gmail.com>
---
 tools/testing/selftests/exec/binfmt_script.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/exec/binfmt_script.py
b/tools/testing/selftests/exec/binfmt_script.py
index 2c575a2..93e4e8b 100755
--- a/tools/testing/selftests/exec/binfmt_script.py
+++ b/tools/testing/selftests/exec/binfmt_script.py
@@ -86,12 +86,12 @@ def test(name, size, good=True, leading="",
root="./", target="/perl",
         else:
             print("not ok %d - binfmt_script %s succeeded when it
should have failed"
                   % (test_num, name))
-            fail_num = 1
+            fail_num += 1
     else:
         if good:
             print("not ok %d - binfmt_script %s failed when it should
have succeeded (rc:%d)"
                   % (test_num, name, proc.returncode))
-            fail_num = 1
+            fail_num += 1
         else:
             print("ok %d - binfmt_script %s (correctly failed bad exec)"
                   % (test_num, name))
@@ -177,3 +177,5 @@ print("# Totals: pass:%d fail:%d xfail:0 xpass:0
skip:0 error:0" % (pass_num, fa
 if test_num != tests:
     raise ValueError("fewer binfmt_script tests than expected! (ran
%d, expected %d"
                      % (test_num, tests))
+
+raise SystemExit(1 if fail_num else 0)
-- 
2.56.1.windows.2
