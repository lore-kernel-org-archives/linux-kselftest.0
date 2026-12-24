Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095583;
	b=CzHXPZeqlE2zDf2mWllkqeyyQereQSwE6FRlf7/yCvh3b2zPKKBW13A9rHVCOZ1QqhsJ
	 v3Vv4pQXigQpDtNEFzxF0rvgPj39I1O7s9nVQfvXNsjfaMXqlfokcWczikMGe8cenLXlL
	 OkxGZpL3ZJe89eHM9Sn4c7aBxfzZYVIIFCP8GOkxsV/1OwsYEXjj0n3k4wId8MBamK1Fh
	 lCxQ+n4maP6JXYi3Cdt87uZ/4R/qNSgHaf3kT/C3fX7hr85AkHzMoB5O8tINBoogX9y4Q
	 Vq4H/NBHAD4+wef2VD7LjBZBFWKB2/X9O0lMFcTEwd7vt67Ug3hB7sBhEfXjM17v6Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095583;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EVUUGp8C8j507JgdKp2SsP2aOFoCG6fDVPLvaKrfb1Y=;
	b=E/pBWO5ZhAGNGFJFgXGECIjHdfzxFM94rrXUjDDTLLdbY0PK5qMe6w1mctvt6NYuK+vo
	 q+CMt1P8oNtazXuLJ02OF3OmyTjCXP0INZrO1PeNVIC8D5OUW1Odxup9VlA9OSQXX5aUW
	 2AyWts3HO38QOxp/jIvPck3doZsLh0JoFkYGlnaO0SAYS34oaXIvuVcXAQRyp1kvHoQIT
	 8P7oVG/AiWHONwExGiNc3JRAkco85/KSxQjkiElRdG1sa/FUGmMdpRcPiontvfAYVuY8L
	 ekoOzrR5rgX90dO7j3djXwl81S3WHnFb1xH9/wB0gWxjbNcH7dr2/AoTa/x5Uzk5SQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cxt6zOtm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B49606A31A;
	Thu, 24 Dec 2026 06:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cxt6zOtm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB241F000DA;
	Thu, 24 Dec 2026 06:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095583;
	bh=EVUUGp8C8j507JgdKp2SsP2aOFoCG6fDVPLvaKrfb1Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cxt6zOtmzK9YkgnWuMOt+Jwk8ZyQTk1t6Q71Ed+EmpUP2J0nXZPGPSnNO4Cc+0LAb
	 jdLgWZIn4GY0mPU5bQZj7J0ggvgxilMIeRi1Xkz9lUUraBCceqHq5fmeOM+P1/cpi8
	 TYd5A4dJsb+S0/cn5oDDztwh9moqOQeW9Qel88n6Nxy2VVz6zywHXhE/0kwEGkt50t
	 FCtrdCVBxEh9ud0odkoN/rFSFPzsFLdGclXHOKvHfn/KVMTHYvXXCHg+DHrC/ahD9u
	 sbvJSOXH4t/8aqvs1JJ4ZDV9Qi7Gx7iX0wg8AglHEJrCQXIhUfAK8orbuIs+v2y+54
	 NTcgp3CtANEow==
Subject: Re: [PATCH net] selftests: net: propagate arp/ndisc test failures
From: netdev-bot+sashiko@kernel.org
To: goodmandqp@gmail.com
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org
Date: Thu, 24 Dec 2026 06:59:42 +0000
Message-ID: <179809558201.179043.326387534356638124@kernel.org>
In-Reply-To: <20261223020359.543-1-goodmandqp@gmail.com>
References: <20261223020359.543-1-goodmandqp@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (2) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A verifier failure recorded in EXIT_STATUS is lost if a later
  setup step aborts the script.
- [Medium] The `help` arm of the test dispatcher can still turn a
  recorded verifier failure into a successful exit.
- [Low] The Fixes: tag names 0ea7b0a454ca (July 2022), but the change
  depends on $ksft_fail and EXIT_STATUS from…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the return
  status of the stimulus commands is ignored, so cases that expect no…
- [Medium] This problem wasn't introduced by this patch, but the
  prerequisite checks in arp_ndisc_untracked_subnets.sh do not match the…
- [Low] This problem wasn't introduced by this patch, but an unknown or
  misspelled test name passed with -t runs nothing and exits 0.
- [Low] This problem wasn't introduced by this patch, but a command
  failure inside setup() or setup_v6() leaks the test's network…

--

selftests: net: propagate arp/ndisc test failures

This commit sets EXIT_STATUS to $ksft_fail when the verifier in
arp_test_gratuitous() or ndisc_test_untracked_advertisements() rejects a
result. It also ends arp_ndisc_untracked_subnets.sh with the aggregate exit
status, so that a printed [FAIL] is no longer reported as a pass.

> Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")

[Severity: Low]
Should the changelog mention the lib.sh prerequisites for this Fixes: tag?

The change relies on ksft_fail and EXIT_STATUS from
tools/testing/selftests/net/lib.sh, and all of these arrived after
0ea7b0a454ca:

  3a0f3367006f ("selftests/net: convert arp_ndisc_untracked_subnets.sh to
  run it in unique namespace") added "source lib.sh" to this script

  51ccf267beb2 ("selftests: lib: Define more kselftest exit codes") added
  ksft_fail

  b219bcfcc92e ("selftests: net: lib: Move logging from forwarding/lib.sh
  here") added EXIT_STATUS

In v6.1 and v6.6 the script does not source lib.sh and never defines
ksft_fail. If the patch is backported there unchanged, this line in
arp_test_gratuitous() and ndisc_test_untracked_advertisements() assigns an
empty string:

	EXIT_STATUS=$ksft_fail

The final "exit $EXIT_STATUS" then becomes a bare exit, which returns the
status of the last command. With the default test list that is 0, so would
the script still pass after printing [FAIL]?

The tree this patch targets is not affected.

> diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> index eef5cbf6eecca..f8f020264f2a3 100755
> --- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> +++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> @@ -151,6 +151,7 @@ arp_test_gratuitous() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can the cases
that expect no neighbour entry print [ OK ] here without having tested
anything?

arp_test_gratuitous() and ndisc_test_untracked_advertisements() both start
with "set -e", but the nested setup() and setup_v6() calls end with "set +e".
That turns errexit off for the rest of the caller, so the status of these
commands is ignored:

arp_test_gratuitous() {
	...
	setup ${arp_accept}
	ip netns exec ${HOST_NS} arping -A -I ${HOST_INTF} -U ${HOST_ADDR} -c1 2>&1 >/dev/null

ndisc_test_untracked_advertisements() {
	...
	setup_v6 $1
	slowwait_for_counter 15 1 \

If arping fails, or slowwait_for_counter times out without seeing an
advertisement, the script carries on to the verifier. verify_arp() and
verify_ndisc() accept empty neighbour output for:

  arp_accept=0
  arp_accept=2 with same_subnet=0
  accept_untracked_na=0
  accept_untracked_na=2 with same_subnet=0

Could the status of these two commands be checked and recorded in EXIT_STATUS
as well?

>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  	cleanup
>  	set +e
> @@ -211,6 +212,7 @@ ndisc_test_untracked_advertisements() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  
>  	cleanup_v6

[Severity: Low]
This isn't a bug introduced by this patch, but are the network namespaces
leaked when a command inside setup() or setup_v6() fails?

Both functions run under "set -e" after setup_ns has created the two
namespaces. For example, in setup_v6():

	setup_ns HOST_NS_V6 ROUTER_NS_V6
	...
	tc -n ${ROUTER_NS_V6} qdisc add dev ${ROUTER_INTF} clsact

If the tc command fails, the script exits at once. cleanup() and cleanup_v6()
are not called, and no EXIT trap is installed.

A later run does not reclaim the namespaces either. setup_ns() picks random
names, and the "start clean" calls run before the namespace variables are set.

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but do the
prerequisite checks in the main section of arp_ndisc_untracked_subnets.sh
still match the tools the script uses?

The script skips when tcpdump is missing:

	if [ ! -x "$(command -v tcpdump)" ]; then
		echo "SKIP: Could not run test without tcpdump tool"
		exit $ksft_skip
	fi

It no longer runs tcpdump since commit ea63ac142925 ("selftests/net: use tc
rule to filter the na packet").

There is no check for tc, which setup_v6() calls under "set -e". When tc is
missing, the script exits with 127 and is reported as a failure, not a skip.

There is also no check for jq, which tc_rule_handle_stats_get() in lib.sh
needs to read the packet counter. Without jq, each of the four ndisc cases
waits for the full 15 second timeout, which is then ignored.

> @@ -281,3 +283,5 @@ do
>  	help) echo "Test names: $TESTS"; exit 0;;

[Severity: Medium]
Can the help arm of this case statement still turn a recorded failure into a
successful exit?

The -t option accepts a whitespace-separated list, so with -t 'arp help':

  arp_test_gratuitous()
      verify_arp rejects the result
      prints [FAIL]
      EXIT_STATUS=$ksft_fail

  next loop iteration matches help)
      exit 0

The new "exit $EXIT_STATUS" is never reached, and the script returns 0 after
printing [FAIL]. The default "arp ndisc" list is not affected.

Would it make sense to use "exit $EXIT_STATUS" in the help arm too?

>  esac

[Severity: Low]
This isn't a bug introduced by this patch, but should an unknown test name
passed with -t be rejected?

The "case $t in" statement in the main loop of arp_ndisc_untracked_subnets.sh
handles only the arp, ndisc and help names and has no default arm. With
-t npdisc nothing matches, EXIT_STATUS keeps its initial 0 from lib.sh, and
the script reports success with no tests run.

>  done
> +
> +exit $EXIT_STATUS

[Severity: Medium]
Is a failure recorded in EXIT_STATUS lost if a later setup step aborts the
script before it gets here?

setup() and setup_v6() run under "set -e", and this line is the only place
the aggregate status is returned. Consider this sequence:

  arp_test_gratuitous()
      prints [FAIL]
      EXIT_STATUS=$ksft_fail

  a later case calls setup() or setup_v6()
      setup_ns()
          ip netns add fails
          return $ksft_skip
      errexit ends the script with status 4

run_one() in tools/testing/selftests/kselftest/runner.sh maps status 4 to a
skip, so the earlier [FAIL] is not reported as a failure.

A failing tc command in setup_v6() similarly ends the script with tc's own
status. If that status is 2, runner.sh reports an xfail.

ksft_exit_status_merge() in lib.sh ranks ksft_fail above both ksft_skip and
ksft_xfail, and the changelog says:

  "A later successful case must not erase an earlier failure."

Could an EXIT trap merge the abort status with EXIT_STATUS, so that an
earlier failure is kept on these paths as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223020359.543-1-goodmandqp%40gmail.com
