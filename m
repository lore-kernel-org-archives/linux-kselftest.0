Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598156;
	b=zpBTIqXwTTTKOzkWYEfdEtRbqcDHEe1az3nZzkK6dsnEesCRiUN6Qay29vhskXVSnbYx
	 RvcjISipLUMzrR8DRVBvVHcZ7HjiXIyAzvi6cfQxgCM8SxtmNrpA9EIEG2CHRa3nPy1HZ
	 DuKpqoM7pcpzT7lL3isxVC6m9pErKNNUhhYFBceYGkgNv+TJbb/SivbL+KllNd04QIV/f
	 DbcGOtq/59S+ZeXVxCynxzdGPCAQarRSQH1g3FiK4vCdOUK4R+qHnBPNS15M9sUN087F8
	 iMS5HKbifUfUcojpKVsCX9CF4jIVCWvisIsTdLLgtSbO5294cDuctqaSswStY/lV/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Og2LP9Pbc+WB+N71YrKp/zx/w0mJjUth5JCdKDiscZE=;
	b=f5J/G+Lc8ULcLMJgkIltComfWWGoCoww+laQZWJ5ksMy7O8thJ5ceEY11tzFgPheG0fy
	 8bUSXBML4qonqasKDhJEHaoE7aZvGLUNXDfok467BVIZGITR0DXDjvpK92ydeWv6lShqh
	 r/HHSTBt0C/a20oixBWo6fXhBYfbwUS1lXieKbGE3aeGZEUH3eR0lQrAsEzWVsKu2V+Fq
	 xubH8LfkJrd5zNQ84F8Rjl/TSK8/uiaHYdOViKeq1fBQkhIoXr1hZnv+9AzvmU5/dbbEK
	 cUqtcUwN5MyHD8kLkvD7pr7RVJ6Oljk7HmjX2GaEAtCvxAgNmccDp5QSZu7R0AYA7SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nk88VXaj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D57606A682
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 02:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D57606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nk88VXaj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so11446990eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 18:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598154; x=1799202954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Og2LP9Pbc+WB+N71YrKp/zx/w0mJjUth5JCdKDiscZE=;
        b=Nk88VXaj1Gh9qtWioh+zaPAdSw00bCHJ3wiuKNkzLWIm/XZi8WooTDwiQs7bIhmR8d
         sj/aGKmGExiDBjnDJojJ1EgQkg2WVpD3PzUmkVIn+AANXxvusVSYUfrwN9udHhCHYsp/
         DprZFn+lz0C5QUVO7j++eWTIdTcAJkqpoiYrb1+mPs0sBGSIvsh9wt8QSk820Iqyd0Uo
         GFfw1zK7Y21XRaIDxuJinPICENWtEjR3Ain2ZJci2p65/UT0b/NPBL8pCw9UQP49kOK9
         KUWHil5EtIwo+UCedlar3shIjgM+ncCTGRyu7yOuEA1JHJxi3mKR1IpBeRqc7LlW6l+N
         xRhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598154; x=1799202954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Og2LP9Pbc+WB+N71YrKp/zx/w0mJjUth5JCdKDiscZE=;
        b=1yR+WpXnrBEx469iprweL/S4P8XnQJw3bz/AmWA5xmeryM/pUnYr5+P4Y72vzIdRtw
         SiHgLXvwkoX7T0E0hkg3T4QvjNcaEpZDfBx4HSiAno+PQGxH3t+2NhiSFj4OFUq4Ja6T
         qCFREObUF7aYZav6EXKgHmTpBMGG+DejqWD+MQj+2GXyISUbmpan9aAtFVb0/CXPshU4
         2sMsC0SOx4LbXEMeBMQSF00Ozbpo2ke0crEWQYnsr1rNLhbDcQmwn11vjlFYrRHXatO8
         rFwAty8FYsqBVvaUJ1ElZ+9NxScGSRgZeKER6bilXx8xuw/XxeVv5WIpsr0z2FMMb7tC
         XRlA==
X-Forwarded-Encrypted: i=1; AL+hErETafMOh64Kl2vyNFnAGnV9FbJj18FxB5vYkGHy8kANqsoyV4lZW1ok1Pbuf5xEP8K/mS4+myoF3n3xOBLF9AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvlcZHgVpQ/5LJETnbBjak9Mm6JnXbdF+0yKPfqQYU8RoDoYQ7
	GCnN5A3UKVP1soRt5Mq2AavKpa2l7Zo4+5m4GV2NnPkLvgTKJHlOSdNU
X-Gm-Gg: AZFdTZcH8ffrrvvHhsiFBqOBDA1RWu0RA/U81rp5tfKCVq65zX8vb4m1mO/98oCJYuO
	t5UeW2eV8a1nO7IiBqvjXbp7QEd3IDlDmeINYh2vwMJ5C5OytqfbBAHBDt/GXloEzzafTXVAOJk
	jp2JVCa5cgvrA8dupjiNdlcoXnuGPjfR1xNvee+k7/ibatk0d6/UTiW0rRkbPNBPPZ+1sUGTrjo
	WBtRa6gG6Qu7PNmzcV/itMSbu9ZUntLCSPVVSBFjSwoShIByLjiYmjzZ6i62mRpb//oEd0l47bB
	+D2Fq0GkaOwZzLxG8PO83PvgWL/Lj1vfZAImNlZUw1lTSrKSv8fjkyOB3VY8DjnN9y/Yfy6RJyi
	gMSQKwZ23+h0ZJHLYlgE95rGH/VmJV3jsX0hBVfFNSBJFAdMt3+TGMP1HQMpWu+IG5VzmBL8n28
	sbD3MMZhx8529duUgN0F3KKKh85/axf0rxbeRGrnSykVyP5KHVW7EoIPGrVrodJlcqvecWZNNg9
	LoX9XcBU74E//cVSQ8d9T8WIfz0rn05rOJ8Xge7KBCs2XNXhww2eWXZNOVquoVa/pUKLIdPT/7+
	arAsHoJY8zREoVTtSpZnDrACOePPLiI9ce0O8NjgNHsPoGCs5O13jMV+SypH6DmPmTEY0PvRc+T
	JmVGsgbBSoHRCuaFBz6XHEvmQfSLIMZclebULky2Ia7dczBSX4eDql/qPCrA8nui47tykLdEoWF
	xla75F1FSthb3WRidlYj7/bFl/8Ky2DwCrYOz28ZBancc=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr38140366eec.14.1798598154324;
        Tue, 29 Dec 2026 18:35:54 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm47312081eec.26.2026.12.29.18.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:35:53 -0800 (PST)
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
Subject: [PATCH net v3] selftests: net: propagate arp/ndisc test failures
Date: Wed, 30 Dec 2026 10:35:34 +0800
Message-ID: <20261230023534.1853-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

The ARP and NDISC tests print [FAIL] when verification fails, but
the script can still return success. The kselftest runner then
reports a pass.

Record verifier failures in EXIT_STATUS and return it after all
requested tests have run.

A later setup abort or the help selector can bypass the final exit.
Use an EXIT trap to give a recorded failure precedence on those paths
and preserve the original exit status when no verifier has failed.

Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
Changes in v3:
- Preserve verifier failures across a later setup abort or help.
- Drop the v2 Reviewed-by because v3 changes the exit handling.

Found by comparing structured protocol data with the selftest code.
ChatGPT assisted with the comparison, patch, tests and changelog.

An isolated fixture forced each of the eight checks to fail in turn.
The original script returned 0 each time and v3 returned 1. All eight
unmodified test cases passed in a QEMU guest with real namespaces.

In separate runs, an ip wrapper injected an ARP verification failure
followed by help, an NDISC setup skip or a setup command returning 2.
v2 returned 0, 4 and 2 respectively. v3 returned 1 in all three cases
and retained 0, 4 and 2 without the preceding failure.

v2: https://lore.kernel.org/netdev/20261224065001.652-1-goodmandqp@gmail.com/
- Shorten the discovery and test notes and move them below the
  separator. No code changes.
v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/

 tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
index eef5cbf6eeccab48acdb08842b9c763893980b7b..fcb6d2c5ce97f961b4886296b39dc567533d774d 100755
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
@@ -268,6 +270,11 @@ if [ ! -x "$(command -v arping)" ]; then
 	exit $ksft_skip
 fi
 
+# Preserve a verifier failure if a later setup step or help exits early.
+trap 'if [ "$EXIT_STATUS" -eq "$ksft_fail" ]; then
+	exit "$ksft_fail"
+fi' EXIT
+
 # start clean
 cleanup &> /dev/null
 cleanup_v6 &> /dev/null
@@ -281,3 +288,5 @@ do
 	help) echo "Test names: $TESTS"; exit 0;;
 esac
 done
+
+exit "$EXIT_STATUS"
