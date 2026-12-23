Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991484;
	b=vgNcKsgSOI7yD2/DZwwlpJBl4xW3wX3F80xiZ+6vfonIalaQEWlsaJvlAlBoofueuFjz
	 HD5X49YwcAfY/udrl9gKBU+uLp0fn+wJyhQ/7ygzpA9eOedXUedWGkiM7u9imgIHgxOww
	 y/GcCw1n5ssufhe4YODtD9yS22k3s9S5g2Vf1v6xC4uH2RSklUtqzweL9b7Is7+3HgMUo
	 BuN3Tj0cubxcBYPq739ZSlfYZemmoWJrjBf/LCn6c44Y4ZBP7Lf0Vw93Z0/dZk+EtpVCP
	 Km39mOhFlgt/JUqv/+2mGasDzy+6/7PVz42a2eNh0tEt3AOiS1HxZK9Q4ILAtRFr12A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JF1LT508giwg9QClthOSEVI533dTWwY7m9yq4tWLHdg=;
	b=NsYxybc1BKbNCuMXLucyGipa8Q2G2x0zld6KA62ES/JoTC9CqRHsp+gss1klohuWkQTS
	 2AKpb8mwlXe/RS2VeEW2LvlP/8Ezn13oCIUSqz2O5pOIjDUbLzJIxd5wQDLgL7h3ZBMXW
	 ru4icvpOs+BI7Ppfv/PfMAmsPfmS/bGJZOI+LeI/5xPvcV+pB+kH9NgaHhiLgfW3Iaqer
	 yUdB/f3ksoeZMYeJ0EmYkrBevoyR+BXNhJL3T/qlvHnW9R4MaZipM6o+gyaxxd48EmxEn
	 DPbbJO011dEWxqcYXhsE/Fhp8lEaBzlE527DwIvXT+f9ghlrE+vnR19ak3lAJz/IFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MEl+0R4i;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA94606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 02:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA94606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MEl+0R4i
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f717c96531so9302275ad.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 18:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797991483; x=1798596283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JF1LT508giwg9QClthOSEVI533dTWwY7m9yq4tWLHdg=;
        b=MEl+0R4iE+k558r6DmtaUWP7ax8yXelZIgTUB94TofoPb7kZF17v9ETwa0Ug3KA/Vk
         YzJXUGnpDhb/DAS/ZQcr7as95YDCIiwY+HfxgEP4f1JJ0M5nh0r+JwzG43sf3Kq1Urhh
         mC2z+4pixd43BdPkDaWU8PqozLP6g3y03T82EczyfntRXny+FCyePUDJSLDxaMOnuriD
         o7qJ1qnQkRVyGvMoX4hwKr73W/du6SN1OXSpKYmO8LZtTW11W5Wq6wCxWrRQuZAMuosN
         hD+AjYjNcdcPFdR0aU5VoMU845RXezpMm7yFDlgMjVD3utQjIYFX/47QQ3lWGvLfAPEK
         +/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991483; x=1798596283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JF1LT508giwg9QClthOSEVI533dTWwY7m9yq4tWLHdg=;
        b=nBkVq4KURe/y4bX3jO4RRnJVhAEKaJOqa2gTEE8pV9kTWVUzqeI67g1oIFiCoq8cbi
         5lsLv/XNorGX7r6G9+f96u0sdudKvijCq3W6/VMp0hnrcBvzbONFV8hITckm2e5aQGFh
         dnD5kXmoKOb6JuxRjuoWmYHFCI/EB4X0L/DZhT+UpAbYH9vsgY4U2xuUdu6SWGmfV8Ui
         oA+Tf5ev1P4uBW/Ppolv0RXA4lK/drAXKBwQJh+Sr+SoZ4z2An8rvJppZ7axk4v3WfSM
         rIwFzYCQQ/9tqHBovpDSr1O8+3+BTmIO/r5DGvxBuahPjDSr+BU0AQx56krdksQS5Vn3
         qgNA==
X-Gm-Message-State: AB4q+uEIGDsmkKKYxLULFM4vSjRUFR7iJdwmVcxGDN+K8S6pjrodwNtu
	HrShy/HqygeEIY7NTLSSxkmJk0w0fgqSReczsIGSWEcLHkNWokfG9WjT
X-Gm-Gg: AZFdTZfeDaZoxqwI9++mAU/ugxoAYOiN2l2yQB2rt/pdLcp+Px6dtgSnasZI8UKWuu0
	/lTEyJ3JJTMfU/GyIpVHiVVwPXDptVVcSaBUN7xN9eCKD1rtKSlMjN9iLpHLJPf3kbmHgu8/OOy
	rCls8Y2QKFYmUiKQWUYg163kmMmg5mikmsphpU81GzHMi3HOdAtArr+E7QkyDCaf39oOyqT9Rbl
	qotLpi+lhFJIbXe/BW8u8tPLdWnZNT/J04uwycem+pev/gHfljnBVJcrj/LqFFmXRjj+TjOfxuo
	YX6ndk3re34BDOHchviyC/Yak5E4T4P7kEkbtt9iDhEurhE6gz304sJ/E7s9yTwmYMztnNPChWA
	0mdjxvDsLEZJ7DpdK4+bjNzdoZQDaQkMNxt+o2bRHiz1UeygG1w1u/euL2AYJHC59i12gS33fU3
	ssqOneN1j8WWKVKMOmiUvJW+tWQF+HpRfXsXWAJGnon81pSR3FQWrYdibyZqsJmJnUG87LX354p
	46LXyqBk2p4FbXn6TVgAVdlJKMblnGqlBFJzuJSJTihgVovZYTIH99lBDXsjtQzZOrf6qjI+LR7
	H0liZqzsZeJM53aL6W5BD3T6Pq8tDMr406IxAK1AM2YCMargDxfhi8OZhh5kl8h0L6MPFdee0vc
	R954Q/23CIAiW4LPBjXubcwq2tIL2EaAhdih+LpG4hAD0U6L1jTdvAm+c46AoKeLEfWrwGaNYiz
	5ki1iaT0A=
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f77210f67bmr30588145ad.23.1797991482964;
        Tue, 22 Dec 2026 18:04:42 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm47426125ad.8.2026.12.22.18.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:04:42 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net] selftests: net: propagate arp/ndisc test failures
Date: Wed, 23 Dec 2026 10:03:56 +0800
Message-ID: <20261223020359.543-1-goodmandqp@gmail.com>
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

arp_test_gratuitous() and ndisc_test_untracked_advertisements()
print [FAIL] when their verifier rejects a result. Neither records
the failure in EXIT_STATUS. Both functions then clean up and return
success, so the script may return zero despite failed tests. The
kselftest runner consequently reports the script as passing.

Set EXIT_STATUS to ksft_fail on either failure path and return the
aggregate exit status after running all requested tests. A later
successful case must not erase an earlier failure.

An offline Bash fixture replacing network operations with controlled
test doubles exercised the eight cases individually with an injected
failure, all-pass, all-fail, ARP-only, NDISC-only, and non-root skip.
The original script returned 0 on every verifier-failure scenario;
the patched script returned 1, retaining all expected case results.
Both scripts passed bash -n. Live network namespace tests were not
performed.

The issue was discovered by AI-assisted source review. The following
offline reproducer uses an isolated temporary directory and replaces
all network commands and namespace helpers with test doubles. Run it
from tools/testing/selftests/net/ once before and once after applying
the patch (no real network operations or kernel changes):

d=$(mktemp -d) || exit 1
cp arp_ndisc_untracked_subnets.sh "$d/test.sh" || exit 1
cd "$d" || exit 1
printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
    'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
    'slowwait_for_counter(){ :; }' >lib.sh
printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
chmod +x mock
for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
PATH="$PWD" /bin/bash test.sh; echo "rc=$?"

Both versions print four FAIL results; the original exits 0 and the
patched script exits 1. Running both under the unmodified kselftest
runner with the same doubles also yielded `ok` before the fix and
`not ok` after it. ChatGPT Dot assisted in preparing the fix, test
fixtures and changelog. Live network namespace tests were not run.

Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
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
