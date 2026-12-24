Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095101;
	b=25aiBXY+O4JiahznJYabATmao3if2nZ1Wwhw3Umfu1SDM9bpmcnRzyafxDi2TbyoFOtt
	 tbSh7V446SoY6iBAG00W3HipgQ431KPVTBSoc3xiHI7jdwnluNzmFlVBikojr7eeR8d6p
	 xI2QzsaZe7ftk1j6AqoAmnaP7o6atYckLvUKJshyZkLCBmbKK7zpmePu4MNaNhSJn9Mi0
	 khKR65y3Y+Rrsyr+Gj48+1KSui57S9QU+Zi3WM0oKb90dGNNKBE9Vc86Je9pJyab6vvMl
	 mFgV1/IzZpkxJ+yKsxFS8GwWL4wp6Oy8EDZhnTV2U65uCUEEn0a7CRBIuESmZgoa8ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aDgdFNsJREY3NOjMZWF12/orjhVnPGzJ/bWwlGhfd0A=;
	b=EGbi65ebUEBK0iLLvnbGH9PCKPWFgodUqEGJ6rzd4vFzuhe7q8OLtBnnHhQlA5MhdtT7
	 yjJ3cu6lJbqV1jME21a5NCaxlpjb8yB29NJBcvCxt1P/Zz1SlFBq+Yqkrn02BK7glpGpH
	 UC7u4GMIfhaEpTa48r31Aqg+WEaBsTy407J911W/7u9v39AwGy0zBH6Oao58OQyjbrkjl
	 iy+cq4xGD2uoLq7AyrK1Ob3Z9r9x0rOZqrEAsClZadjTnGJJiVuHDjsWTk0b5XC2W8WzW
	 yishEhN2Xbkfe7e1djFP8s8JfIzFE3ISJAbkh62ECZWjgzrXcqVXPdlwkcdO6PfVtXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6a6ji6u;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06140606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 06:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06140606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6a6ji6u
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd69954c755so2359322a12.3
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095100; x=1798699900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDgdFNsJREY3NOjMZWF12/orjhVnPGzJ/bWwlGhfd0A=;
        b=k6a6ji6ufLKJPgqcMj44qMKnQf2zYBkcXvYruA07wwJcZFmV3yOHBNcKPKFlr9RBdx
         ylYEeY+nitjej0xo+KERB+R0XV24Ti4hF4P09BoM2LsTry7WgAGxXOAfTSBMCH2q6vOs
         7banCWpVRGstMbHcghSU1AvM59KVIegy4oT+QsxuN7MO5j2eCeOFCeBWoTgXv/yNeTY/
         XzmfFz+MGusfyRH7JnHR1xy/c22/I6TUUGVCD1uhr2nRmfXfoOSQ8p+APwsLNAZ7xerX
         Or0lcNE41aTFcKPoWC6QQXvPfC/nJ2EOevwF9rbm6oB17ZfhvKDtP5+3vmRybX3wpDgJ
         f4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095100; x=1798699900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aDgdFNsJREY3NOjMZWF12/orjhVnPGzJ/bWwlGhfd0A=;
        b=CCf1btYhOIe8Rsn+jMvuJ7Gdf19cs7MiBxdF47TOdRtrD8WwxNu8txw4jy+Sr9Ql4y
         vV1zUjVlbjicxiL2iOxOArDn70bdfa4t1l+qaTuQ3AHvZaWpw0LSci4btxejT8AA4mGu
         Qxyl2ZH0VknLiGwWTbq+0L2DsX1IhpTRkL8qT+d6PE4UjDCTCXo13lEVp4GflXU14bSm
         oQnZdQnWlN3tkgfIZEXCHILmGbjjrMEVx6lYo1+Wt8V4opbcXXKraxQK8g9qe2XUUrFv
         u1/asNKVV/kptfNrPCqeAsbh1MQqCtZfaQN6mLbrcFHhD7UojtUxSI3yYdb3C6QkbXDq
         rdyQ==
X-Forwarded-Encrypted: i=1; AL+hErHZKaF2gn4H+dDa/oJBOFELr78BLyeAdQ06GGkkYll6+LTFgRlzMGrmENjnkXuM9fbG84ik/sJVSgKhQFVM9NM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyOQjVBlBaSFPIn9J9kSjgfDth+DNXyec0eNdCYfuRj66CzbSl
	vUUkCIoo9JsAhu3eIRejzc6BIJ/2ooKB8I57oy8E+qt0ycczsRQyymw4
X-Gm-Gg: AZFdTZdb+vWlDy5Cq47f/3H14cKaFCcRyYYSIjExG9aFZdDEtI8lTWF+L8zn7QUxDWS
	w2Mosro4STp5CDP7StYKnhYoR47v/8CTkloKI0cAhqdYCwL8MVjRzBXfAFomviQtfZYGO2idc0T
	D6gKg2efXQcUsaeiyZhxP/Q+nfSUGN7SUPBfiCWiVWOu2oUP48JO5iKmh8sObMm5RGE92+dm7qq
	d79mIu6SfQnmiWdsSLp9q1KOGvinvSKKAayvvNbn0U0Qfttzc9oK+Uvmo1AfbDw/ULQhfdb6wnV
	Hur3arIDlg3Molf0WI0epKFBHJ/0bm6FQepKpizfkFcv9ikk2rJlXOpOORq0+/zK5MwNze2sade
	v8P3lCzLpcyx244uU/YkmBnjt/umyPzxgDZq2MOu7fYiutlmAXJGBGWifgeZsDRnlPLJ/3L44+M
	Jd+ynSKy+LWg9KFkExgNlsnFkrtv1oilQ46zu73pmtkwAVDBEnh0AhuE7Upy10Hv49mQeSEgl2h
	UFGUW9GSpmql/PGQe/fUUaN6PhzoKFb/oqM95Ve9GxaQiu6ZlNOK73lg8dzQ8yXCo8AFiQKsLis
	lidOre81DrqpEAaJQqjbNSf10uYQ6beH7rZLmYzXSSDELXWzDIvTfeX79bqJskNX2Ry715OTGDM
	saESfmXw/IPdti6ECt1jDWlLbYhLu/B7MWEe9PTq3xBBkhc/zfs0RESznS51XZDuBMRfic8U55Z
	EEDgiXQog=
X-Received: by 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3bbbb44e525mr6643992a91.22.1798095100333;
        Wed, 23 Dec 2026 22:51:40 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm12949507a12.17.2026.12.23.22.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:51:39 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: Hangbin Liu <hangbin.liu@linux.dev>,
	linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
Date: Thu, 24 Dec 2026 14:49:52 +0800
Message-ID: <20261224065001.652-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <ayx9Xleg8a1r-CaI@fedora>
References: <ayx9Xleg8a1r-CaI@fedora>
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

arp_test_gratuitous() and ndisc_test_untracked_advertisements()
print [FAIL] when their verifier rejects a result. Neither records
the failure in EXIT_STATUS. Both functions then clean up and return
success, so the script may return zero despite failed tests. The
kselftest runner consequently reports the script as passing.

Set EXIT_STATUS to ksft_fail on either failure path and return the
aggregate exit status after running all requested tests. A later
successful case must not erase an earlier failure.

Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
Changes in v2:
- Move the shortened discovery and test notes below the separator,
  as requested by Hangbin Liu. No code changes.

Found during data-driven white-box semantic reconciliation of
structured protocol data reconstructed from standards with open-source
implementation and test code, using AI to perform the comparison.
In this case, tracing both [FAIL] paths showed that neither updated
EXIT_STATUS and the aggregate status was not returned. An isolated
reproducer confirmed a false pass in the kselftest runner.

Offline reproducer (from tools/testing/selftests/net/, before and
after the patch):

  d=$(mktemp -d) || exit 1
  cp arp_ndisc_untracked_subnets.sh "$d/test.sh" && cd "$d" || exit 1
  printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
      'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
      'slowwait_for_counter(){ :; }' >lib.sh
  printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
  chmod +x mock
  for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
  PATH="$PWD" /bin/bash test.sh; echo "rc=$?"

Four [FAIL] results, rc=0 before and rc=1 after; kselftest runner:
ok -> not ok. Both pass bash -n. No live namespace tests. ChatGPT Dot
assisted source review, the patch and the offline fixture.

v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/

 tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
index eef5cbf..f8f0202 100755
--- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
+++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
@@ -151,6 +151,7 @@ arp_test_gratuitous() {
 		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
 	else
 		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
+		EXIT_STATUS=$ksft_fail
 	fi
 	cleanup
 	set +e
@@ -211,6 +212,7 @@ ndisc_test_untracked_advertisements() {
 		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
 	else
 		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
+		EXIT_STATUS=$ksft_fail
 	fi
 
 	cleanup_v6
@@ -281,3 +283,5 @@ do
 	help) echo "Test names: $TESTS"; exit 0;;
 esac
 done
+
+exit $EXIT_STATUS
